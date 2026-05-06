classdef LocalSextACT
    %UNTITLED7 Summary of this class goes here
    %   Detailed explanation goes here

    properties
        ACT =  [ 1  1  0  0; -1 -1  0  0; -1  1  0  0; 1 -1  0  0; 0  0  1  1; 0  0 -1 -1 ; 0  0 -1  1; 0  0  1 -1];
        S1X = [1 1 0 0; 0 0 0 0];
        S1Y = [0 0 0 0; 1 1 0 0];
        S2X = [0 0 1 1; 0 0 0 0];
        S2Y = [0 0 0 0; 0 0 1 1];
        M_out
        M_in
        M_put
        act
        % S1 Family Names:  
        XL1_set_2145 = 'SIOC:SYS1:ML00:AO551'
        XR1_set_2365 = 'SIOC:SYS1:ML00:AO566'
        YL1_set_2145 = 'SIOC:SYS1:ML00:AO556' 
        YR1_set_2365 = 'SIOC:SYS1:ML00:AO571'
        % S2 Family Names:  
        XL2_set_2165 = 'SIOC:SYS1:ML00:AO501' 
        XR2_set_2335 = 'SIOC:SYS1:ML00:AO516'
        YL2_set_2165 = 'SIOC:SYS1:ML00:AO506'
        YR2_set_2335 = 'SIOC:SYS1:ML00:AO521'
    end

    methods
            function app = untitled7(inputArg1,inputArg2)
                            
                %   Detailed explanation goes here
                app.Property1 = inputArg1 + inputArg2;
            end
    
        function M_out = SextAct(app)
            app.ACT(app.act,:);
            app.M_in  = [ lcaGet(app.XL1_set_2145), lcaGet(app.XR1_set_2365),  lcaGet(app.XL2_set_2165), lcaGet(app.XR2_set_2335)
                                     lcaGet(app.YL1_set_2145), lcaGet(app.YR1_set_2365),  lcaGet(app.YL2_set_2165), lcaGet(app.YR2_set_2335)];
            %
            app.M_out = app.M_in+app.C*(app.S1X.*app.ACT(app.act,:));        
        end
        
        function Mput (app)
            app.M_put  = [lacPut(app.XL1_set_2145,app.M_out(1,1))) lacPut(app.XR1_set_2365,app.M_out(1,2))) lacPut(app.XL2_set_2165,app.M_out(1,3))) lacPut(app.XR2_set_2335,app.M_out(1,4)))
            lacPut(app.YL1_set_2145,app.M_out(2,1))) lacPut(app.YR1_set_2365,app.M_out(2,2))) lacPut(app.YL2_set_2165,app.M_out(2,3))) lacPut(app.YR2_set_2335,app.M_out(2,4)))];
        end 


    end % Methods 
end