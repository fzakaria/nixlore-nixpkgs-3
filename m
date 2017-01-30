From: "rongcuid" <rongcuid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to display the Thunderbird on the menu
Date: Mon, 30 Jan 2017 21:56:00 +0000
Message-ID: <19295.c276204262@nixpkgs.nixlore.dev>
In-Reply-To: <19295@nixpkgs.nixlore.dev>
References: <19295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19295#issuecomment-276204262
X-GitHub-Login: rongcuid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this problem, where Thunderbird does not show up in KDE 5 menu, but I can run it from terminal/Alt-F2 as normal.

System info:
```
$ nixos-version                                                                                                                                                                      
16.09.1599.5fff5a9 (Flounder)                                                                                                                                                                              
                                                                                                                                                                                                           
$ nix-env --version                                                                                                                                                                  
nix-env (Nix) 1.11.6                                                                                                                                                                                       
                                                                                                                                                                                                           
$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"16.09.1599.5fff5a9"   
```
