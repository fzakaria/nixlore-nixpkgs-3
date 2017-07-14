From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bochs: 2.6.8 -> 2.6.9
Date: Fri, 14 Jul 2017 07:50:34 +0000
Message-ID: <27278.c315295604@nixpkgs.nixlore.dev>
In-Reply-To: <27278@nixpkgs.nixlore.dev>
References: <27278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27278#issuecomment-315295604
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this error a critical one?
```
$ bochs
========================================================================                                                                                                                      
                       Bochs x86 Emulator 2.6.9                                                                                                                                               
               Built from SVN snapshot on April 9, 2017                                                                                                                                       
                  Compiled on Apr  9 2017 at 06:46:13                                                                                                                                         
========================================================================                                                                                                                      
00000000000i[      ] LTDL_LIBRARY_PATH not set. using compile time default '/nix/store/l6m5mzz4w099wbc35bndpa9qcrxpcxm5-bochs-2.6.9/lib/bochs/plugins'                                        
00000000000i[      ] BXSHARE not set. using compile time default '/nix/store/l6m5mzz4w099wbc35bndpa9qcrxpcxm5-bochs-2.6.9/share/bochs'                                                        
00000000000i[      ] lt_dlhandle is (nil)                                                                                                                                                     
00000000000p[      ] >>PANIC<< dlopen failed for module 'usb_common' (libbx_usb_common.so): file not found                                                                                    
00000000000e[SIM   ] notify called, but no bxevent_callback function is registered                                                                                                            
00000000000e[SIM   ] notify called, but no bxevent_callback function is registered                                                                                                            
========================================================================                                                                                                                      
Bochs is exiting with the following message:                                                                                                                                                  
[      ] dlopen failed for module 'usb_common' (libbx_usb_common.so): file not found                                                                                                          
========================================================================                                                                                                                      
00000000000i[SIM   ] quit_sim called with exit code 1      
```
