From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notify-osd-customizable: init at 0.9.35+16.04.20160415
Date: Fri, 31 Aug 2018 06:26:33 +0000
Message-ID: <43226.c417565092@nixpkgs.nixlore.dev>
In-Reply-To: <43226@nixpkgs.nixlore.dev>
References: <43226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43226#issuecomment-417565092
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43226&attempt_id=a619d68d-7863-4f0d-be28-cb7df1d3ca80)

Attempted: notify-osd-customizable

Partial log (click to expand)
```
glibPreFixupPhase
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fzpv62a8l1kfrvpl7ay8dxhq3wxdqh6a-notify-osd-0.9.35+16.04.20160415
shrinking /nix/store/fzpv62a8l1kfrvpl7ay8dxhq3wxdqh6a-notify-osd-0.9.35+16.04.20160415/bin/.notify-osd-wrapped
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fzpv62a8l1kfrvpl7ay8dxhq3wxdqh6a-notify-osd-0.9.35+16.04.20160415/bin
patching script interpreter paths in /nix/store/fzpv62a8l1kfrvpl7ay8dxhq3wxdqh6a-notify-osd-0.9.35+16.04.20160415
checking for references to /build in /nix/store/fzpv62a8l1kfrvpl7ay8dxhq3wxdqh6a-notify-osd-0.9.35+16.04.20160415...
/nix/store/fzpv62a8l1kfrvpl7ay8dxhq3wxdqh6a-notify-osd-0.9.35+16.04.20160415
```
