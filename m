From: "rbvermaa" <rbvermaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Azure image
Date: Sat, 06 Sep 2014 18:35:37 +0000
Message-ID: <3986.c54723891@nixpkgs.nixlore.dev>
In-Reply-To: <3986@nixpkgs.nixlore.dev>
References: <3986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3986#issuecomment-54723891
X-GitHub-Login: rbvermaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rgardler Trying to run a generated NixOS image on Azure. However, it seems to be stuck in provisioning stage. Any way to e.g. get console output or more logging?

```
$ azure vm show nixos-test1                                            
info:    Executing command vm show                                                                                                         
+ Getting virtual machines                                                                                                                 
data:    DNSName "nixos-test1.cloudapp.net"                                                                                                
data:    Location "West Europe"                                                                                                            
data:    VMName "nixos-test1"                                                                                                              
data:    IPAddress "100.73.32.39"                                                                                                          
data:    InstanceStatus "Provisioning"                                                                                                     
data:    InstanceSize "Large"                                                                                                              
data:    Image "nixos-test"                                                                                                                
data:    OSDisk hostCaching "ReadWrite"                                                                                                    
data:    OSDisk name "nixos-test1-nixos-test1-2014-09-06"                                                                                  
data:    OSDisk mediaLink "https://portalvhdsrhwstp9614rfb.blob.core.windows.net/vm-images/kewyuimo.ve4201409061819350700.vhd"             
data:    OSDisk sourceImageName "nixos-test"                                                                                               
data:    OSDisk operatingSystem "Linux"                                                                                                    
data:    Network Endpoints 0 localPort 22                                                                                                  
data:    Network Endpoints 0 name "SSH"                                                                                                    
data:    Network Endpoints 0 port 22                                                                                                       
data:    Network Endpoints 0 protocol "tcp"                                                                                                 
data:    Network Endpoints 0 virtualIPAddress "23.97.227.143"                                                                              
data:    Network Endpoints 0 enableDirectServerReturn false                                                                                
info:    vm show command OK                                   
```
