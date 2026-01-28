%% Adding fieldtrip in path
%clc
%clear all
%restoredefaultpath 
%%code_dir = ('/Users/mac/Documents/RW-IITM/EEG_WORKSHOP'); % <<<< change this as per your directory name
ft_dir   = ('/Users/mac/Documents/RW-IITM/FIELDTRIP TOOLBOX'); % <<<< change this as per your directory name
addpath(ft_dir)
ft_defaults
%cd(code_dir)
%addpath('functions/')
ver
%% 
%% Set data directory and other parameters   
data_dir =('/Users/mac/Documents/RW-IITM/MEG DATA/sub-24/'); % <<<< change this as per your directory name
filename = [data_dir, 'sub-24_ses-01_task-track_run-01_ica.fif'];
cfg = [];
cfg.dataset = filename;
raw_meg = ft_preprocessing(cfg);
%% %% Browse/review raw data
cfg          = [];
cfg.viewmode = 'vertical'; % 'butterfly'
%cfg.blocksize= 5;
cfg.dataset  = filename;
cfg.preproc.demean = 'yes';
artf = ft_databrowser(cfg);

%% %% Define trials (epoching)
cfg = [];
cfg.dataset              = filename;
cfg.channel              = 'MEG*';
cfg.trialdef.eventtype   = 'STI101';
cfg.trialdef.prestim     = 0.1;   % 100 ms
cfg.trialdef.poststim    = 0.5;   % 500 ms

cfg = ft_definetrial(cfg);
 
%% %Preprocess epoched MEG data
cfg.demean           = 'yes';
cfg.baselinewindow   = [-0.1 0];
cfg.channel          = 'MEG*';

epoched_meg = ft_preprocessing(cfg);
%% %Visualizing epoched data
cfg = [];
cfg.viewmode = 'vertical';
ft_databrowser(cfg, epoched_meg);

%% Load data
data_dir 
%% 


