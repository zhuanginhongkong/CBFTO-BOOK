%% GRAPHICAL INTERFACE FOR TWO OPTIMIZATION STAGES
classdef GUITopo
  methods (Static)
    %% CREATE TWO INDEPENDENT HISTORY SLIDERS
    function H = GUIDemo(obj)
      win = figure('Name','Density histories','Visible','on');
      set(win,'Color','w','MenuBar','none','NumberTitle','off')
      H.Window = win;
      data = {obj.Output.FirstMeshing,obj.Output.SecondMeshing};
      names = {'Initial mesh','First body-fitted mesh'};
      offset = [0 obj.Output.Designcheck];
      for k = 1:2
        s = data{k};
        y = 0.04+0.50*(2-k);
        ax = axes('Parent',win,'Position',[0.05 y 0.81 0.36]);
        n = numel(s.Xphy);
        step = 1/max(1,n-1);
        bar = uicontrol(win,'Style','slider','Units','normalized');
        bar.Position = [0.91 y 0.04 0.36];
        bar.SliderStep = [step min(1,5*step)];
        bar.Value = 1;
        draw = @GUITopo.ResultDemo;
        bar.Callback = @(src,~) draw(src,ax,s,names{k},offset(k));
        draw(bar,ax,s,names{k},offset(k))
        H.Slider{k} = bar;
        H.Subfigure{k} = ax;
      end
    end
    %% FIND THE LOCAL AND GLOBAL ITERATION NUMBERS
    function ResultDemo(bar,ax,s,name,offset)
      k = 1+round(bar.Value*(numel(s.Xphy)-1));
      GUITopo.IterationDemo(s.p,s.t,s.Xphy{k},ax)
      title(ax,sprintf('%s   Iteration %d',name,offset+k))
    end
    %% DISPLAY THE SELECTED DENSITY FIELD
    function IterationDemo(p,t,x,ax)
      cla(ax)
      patch(ax,'Faces',t,'Vertices',p,'FaceVertexCData',x)
      set(ax.Children,'FaceColor','flat','EdgeColor','k')
      colormap(ax,summer(256))
      caxis(ax,[0 1])
      axis(ax,'equal','tight','off')
      set(ax,'YDir','reverse')
    end
  end
end
