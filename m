From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm crash on unstable
Date: Tue, 21 Mar 2017 18:49:21 +0000
Message-ID: <24172.c288181082@nixpkgs.nixlore.dev>
In-Reply-To: <24172@nixpkgs.nixlore.dev>
References: <24172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24172#issuecomment-288181082
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose this is the most interesting part:
```
(WW) xf86OpenConsole: VT_ACTIVATE failed: Operation not permitted              
(EE)                                                                           
Fatal server error:                                                            
(EE) xf86OpenConsole: Switching VT failed                                      
(EE)                                                                           
Please consult the The X.Org Foundation support                                
         at http://wiki.x.org                                                  
 for help.                                                                     
(EE) Please also check the log file at "/dev/null" for additional information. 
(EE)                                                                           
(WW) xf86CloseConsole: KDSETMODE failed: Operation not permitted               
(WW) xf86CloseConsole: VT_SETMODE failed: Operation not permitted              
(WW) xf86CloseConsole: VT_ACTIVATE failed: Operation not permitted             
(EE) Server terminated with error (1). Closing log file.                       
Unable to run X server                                                         
```

... but that doesn't enlighten me in any way.
