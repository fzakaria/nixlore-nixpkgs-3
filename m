From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm-gtk-greeter: 2.0.3 -> 2.0.4
Date: Tue, 27 Feb 2018 15:08:18 +0000
Message-ID: <35856.c368909093@nixpkgs.nixlore.dev>
In-Reply-To: <35856@nixpkgs.nixlore.dev>
References: <35856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35856#issuecomment-368909093
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35856&attempt_id=0fe50f4f-1d3c-46c8-84e1-eb1b9132d3a3)

Partial log (click to expand)
```
make[1]: Leaving directory '/tmp/nix-build-lightdm-gtk-greeter-2.0.4.drv-0/lightdm-gtk-greeter-2.0.4'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9jrlm1xr5q3hxvwp0807x2n1kq7pdsp1-lightdm-gtk-greeter-2.0.4
shrinking /nix/store/9jrlm1xr5q3hxvwp0807x2n1kq7pdsp1-lightdm-gtk-greeter-2.0.4/sbin/.lightdm-gtk-greeter-wrapped
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9jrlm1xr5q3hxvwp0807x2n1kq7pdsp1-lightdm-gtk-greeter-2.0.4/sbin 
patching script interpreter paths in /nix/store/9jrlm1xr5q3hxvwp0807x2n1kq7pdsp1-lightdm-gtk-greeter-2.0.4
checking for references to /tmp/nix-build-lightdm-gtk-greeter-2.0.4.drv-0 in /nix/store/9jrlm1xr5q3hxvwp0807x2n1kq7pdsp1-lightdm-gtk-greeter-2.0.4...
moving /nix/store/9jrlm1xr5q3hxvwp0807x2n1kq7pdsp1-lightdm-gtk-greeter-2.0.4/sbin/* to /nix/store/9jrlm1xr5q3hxvwp0807x2n1kq7pdsp1-lightdm-gtk-greeter-2.0.4/bin
```
