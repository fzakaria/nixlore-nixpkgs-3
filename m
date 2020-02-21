From: "karolchmist" <karolchmist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Alacritty won't start - found no glX extensions
Date: Fri, 21 Feb 2020 10:50:48 +0000
Message-ID: <80702.c589602631@nixpkgs.nixlore.dev>
In-Reply-To: <80702@nixpkgs.nixlore.dev>
References: <80702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80702#issuecomment-589602631
X-GitHub-Login: karolchmist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, thanks @Mic92 ! I have Intel HD Graphics 530, but not sure which driver corresponds to it... Will rollback to the previous generation of Nixos and check.

BTW, can't run those commands either: 
```
➜  ~ glxinfo                                                                                                                                                                   ~
name of display: :0.0
Error: couldn't find RGB GLX visual or fbconfig

➜  ~ glxgears                                                                                                                                                                  ~
Error: couldn't get an RGB, Double-buffered visual
```
