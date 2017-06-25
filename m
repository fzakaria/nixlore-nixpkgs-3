From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiled: 0.18.2 -> 1.0.1
Date: Sun, 25 Jun 2017 08:08:02 +0000
Message-ID: <26829.c310889104@nixpkgs.nixlore.dev>
In-Reply-To: <26829@nixpkgs.nixlore.dev>
References: <26829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26829#issuecomment-310889104
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

crashes on start (in nix-shell and installed with nix-env).

```
$ tiled
This application failed to start because it could not find or load the Qt platform plugin "xcb"                                                                                               
in "".                                                                                                                                                                                        
                                                                                                                                                                                              
Available platform plugins are: minimal, offscreen, vnc, xcb.                                                                                                                                 
                                                                                                                                                                                              
Reinstalling the application may fix this problem.                                                                                                                                            
[1]    24575 abort (core dumped)  tiled  
```

@ttuegel might know the answer.
