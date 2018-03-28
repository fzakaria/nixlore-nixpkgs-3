From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-provider-libvirt: init at 0.3
Date: Wed, 28 Mar 2018 03:46:08 +0000
Message-ID: <37852.c376751917@nixpkgs.nixlore.dev>
In-Reply-To: <37852@nixpkgs.nixlore.dev>
References: <37852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37852#issuecomment-376751917
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37852&attempt_id=394d8f40-5311-4cde-b976-f3f93c016f03)

Attempted: terraform-provider-libvirt

Partial log (click to expand)
```
checking for stat... yes
checking for stat64... yes
checking for __xstat... yes
checking for __xstat64... yes
checking for lstat... (cached) yes
checking for lstat64... yes
checking for __lxstat... yes
building of '/nix/store/3wb0f66fryax6n2wa4d6y0y80h8kzs13-libvirt-4.1.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/7ld3q6s6l3ycwh5k5fda1mfpp9mv0jw7-terraform-provider-libvirt-0.3.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/7ld3q6s6l3ycwh5k5fda1mfpp9mv0jw7-terraform-provider-libvirt-0.3.drv' failed
```
