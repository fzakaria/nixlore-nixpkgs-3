From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emby: 3.2.60.0 -> 3.2.70.0
Date: Mon, 26 Feb 2018 04:51:27 +0000
Message-ID: <35630.c368389619@nixpkgs.nixlore.dev>
In-Reply-To: <35630@nixpkgs.nixlore.dev>
References: <35630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35630#issuecomment-368389619
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35630&attempt_id=ed2da625-305f-4f76-81fa-b04bf44aa0b7)

Partial log (click to expand)
```
no configure script, doing nothing
building
glibPreInstallPhase
installing
glibPreFixupPhase
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/hfdfxc3d3h9p1ya6pdis1dc4pc727q62-emby-3.2.70.0/bin
patching script interpreter paths in /nix/store/hfdfxc3d3h9p1ya6pdis1dc4pc727q62-emby-3.2.70.0
/nix/store/hfdfxc3d3h9p1ya6pdis1dc4pc727q62-emby-3.2.70.0
```
