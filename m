From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] [WIP] buildRustPackage: enable strictDeps
Date: Sun, 29 Mar 2020 00:03:38 +0000
Message-ID: <82852.c605536027@nixpkgs.nixlore.dev>
In-Reply-To: <82852@nixpkgs.nixlore.dev>
References: <82852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82852#issuecomment-605536027
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, here's my results:
```
62 package marked as broken and skipped:
AgdaSheaves TotalParserCombinators agdaBase autotrace bitvector categories epsxe fast-neural-doodle gimpPlugins.exposureBlend gimpPlugins.focusblur gimpPlugins.texturize gitAndTools.git-dit gtk-sharp-3_0 hhvm hyper-haskell idutils intec
ture-cli invoice2data k9copy loadcaffe mapmap mikutter monodevelop natron neural-style notify-sharp openmodelica photoflow polkadot pretty python37Packages.blaze python37Packages.odo python38Packages.arviz python38Packages.blaze python3
8Packages.odo python38Packages.optuna python38Packages.rl-coach rabbitvcs sit synfigstudio torch torch-hdf5 transcribe vimPlugins.youcompleteme vimiv xfce.xfce4-dict-plugin xfce.xfce4-eyes-plugin xfce.xfce4-fsguard-plugin xfce.xfce4-gen
mon-plugin xfce.xfce4-mailwatch-plugin xfce.xfce4-mpc-plugin xfce.xfce4-notes-plugin xfce.xfce4-timer-plugin xfce.xfce4-vala-panel-appmenu-plugin xfce.xfce4_dict_plugin xfce.xfce4_eyes_plugin xfce.xfce4_fsguard_plugin xfce.xfce4_genmon_
plugin xfce.xfce4_mailwatch_plugin xfce.xfce4_mpc_plugin xfce.xfce4_notes_plugin xfce.xfce4_timer_plugin

60 package failed to build:
AgdaStdlib agdaIowaStdlib amp cargo-download cargo-update cedille citrix_workspace citrix_workspace_19_10_0 citrix_workspace_19_6_0 citrix_workspace_19_8_0 contrast fluidasserts fluxus fractal geeqie gencfsm gnome-builder gnome-podcasts
 httplz hydra-cli ib-controller jucipp jwm khal luxcorerender mopidy-mopify mopidy-musicbox-webclient mopidy-soundcloud mopidy-spotify-tunigo mopidy-youtube nasc navit newsboat nix-du obs-ndi panopticon parallel-rust parinfer-rust ping
python37Packages.arviz python37Packages.dask-jobqueue python37Packages.datashader python37Packages.intake python37Packages.rl-coach sequoia python37Packages.streamz python37Packages.stumpy python37Packages.sunpy python38Packages.dask-jo
bqueue python38Packages.datashader python38Packages.intake python38Packages.sequoia python38Packages.streamz rink ripasso-cursive stm32cubemx tensorman uutils-coreutils vdirsyncer vector
```
