From: "username1001101" <username1001101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Git Master: CherryPy fails to build
Date: Thu, 31 Oct 2019 05:47:11 +0000
Message-ID: <72154.c548225757@nixpkgs.nixlore.dev>
In-Reply-To: <72154@nixpkgs.nixlore.dev>
References: <72154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72154#issuecomment-548225757
X-GitHub-Login: username1001101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It still failes to build:

```
writing top-level names to dogpile.cache.egg-info/top_level.txt                                                                                                                              
reading manifest file 'dogpile.cache.egg-info/SOURCES.txt'                                                                                                                                   
reading manifest template 'MANIFEST.in'                                                                                                                                                      
warning: no files found matching '*.jpg' under directory 'docs'                                                                                                                              
warning: no files found matching '*.sty' under directory 'docs'                                                                                                                              
warning: no files found matching '*.dat' under directory 'tests'                                                                                                                             
warning: no files found matching 'CHANGES*'                                                                                                                                                  
no previously-included directories found matching 'docs/build/output'                                                                                                                        
writing manifest file 'dogpile.cache.egg-info/SOURCES.txt'                                                                                                                                   
running build_ext                                                                                                                                                                            
python setup.py test is deprecated by pypa.  Please invoke 'tox' with no arguments for a basic test run.
  WARNING: The script cherryd is installed in '/nix/store/2mjan0qifwca339kklmdjr6sypi347g7-python3.7-cherrypy-18.1.2/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
checking for g++ option to produce PIC... -fPIC -DPIC                                                                                                                                        
Successfully installed CherryPy-18.1.2                                                                                                                                                       
checking if g++ PIC flag -fPIC -DPIC works... yes                                                                                                                                            

builder for '/nix/store/wk0wd6v55x1jsmy021fwmdw7xv1zhlbc-python3.7-dogpile.cache-0.8.0.drv' failed with exit code 1                                                                          
building '/nix/store/f2nbifvxcjmc5n0ra717y7cvpvfdvb3y-nixos-help.drv'...                                                                                                                     
cannot build derivation '/nix/store/kcp81c21ws649brx93589lkk5aw14q9m-nox-0.0.6.drv': 1 dependencies couldn't be built                                                                        
building '/nix/store/sb70g53b7bwm9km4f8mmg94b1h0v9ra4-python3.7-html2text-2019.9.26.drv'...                                                                                                  
building '/nix/store/9bxi1p65b28h3yypp555xa704733qbj0-reload-container.drv'...                                                                                                               
building '/nix/store/8fpqb0gm37l080kcmxy33fi28aszwn3a-rspamd-overrides-extra-config.inc.drv'...                                                                                              
building '/nix/store/c0pvc4252s1866m34rxk5lmk1mlqwlrf-rspamd-overrides-worker-proxy.inc.drv'...                                                                                              
building '/nix/store/sdvpah23isah1rkc53irn1h8pz7382gi-rspamd.conf.drv'...                                                                                                                    
cannot build derivation '/nix/store/s48q58875km7gp6fsc3mcgwm7in8lnl3-system-path.drv': 1 dependencies couldn't be built                                                                      
building '/nix/store/k7s05vjslam3w5h9n4w2db618hqn1l0h-udev-path.drv'...                                                                                                                      
building '/nix/store/h63d3d90pkasyiinzrkyp6zjxkybfwls-udev-rules.drv'...                                                                                                                     
building '/nix/store/9lgmdsdi34gl3ii0c35ly8dhnm6f6vdm-udhcp-script.drv'...                                                                                                                   
building '/nix/store/v2pdfaqvv2zzm17vlkcjahfchli822vr-unit-activate-virtual-mail-users.service.drv'...                                                                                       
building '/nix/store/plcr02dhfwld3q3p76630pqngpin122c-unit-alsa-store.service.drv'...                                                                                                        
building '/nix/store/v0n85j5av9cx3my7mhqv44d0rp2847zx-unit-audit.service.drv'...                                                                                                             
building '/nix/store/3jg7dbjrs7rjrrx16ydh5s4bb31fjw6v-unit-console-getty.service-disabled.drv'...                                                                                            
cannot build derivation '/nix/store/ypdwwr1mm081x4r23jpy3rbzggwkg76q-nixos-system-servi-20.03.git.443f1a4.drv': 1 dependencies couldn't be built                                             
error: build of '/nix/store/ypdwwr1mm081x4r23jpy3rbzggwkg76q-nixos-system-servi-20.03.git.443f1a4.drv' failed
```

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.79, NixOS, 20.03.git.4b0508a (Markhor)`                                                                                                                              
 - multi-user?: `yes`                                                                                                                                                                        
 - sandbox: `yes`                                                                                                                                                                            
 - version: `nix-env (Nix) 2.3.1`                                                                                                                                                            
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`                                                                                                                             
 - channels(root): `"nixos-19.09pre192418.e19054ab3cd"`
