From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] granite: 5.1.0 -> 5.2.0
Date: Fri, 02 Nov 2018 17:18:56 +0000
Message-ID: <49648.c435449889@nixpkgs.nixlore.dev>
In-Reply-To: <49648@nixpkgs.nixlore.dev>
References: <49648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49648#issuecomment-435449889
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49648&attempt_id=5fb48ee4-f62c-41bf-8ff0-da41def6a6ad)

Attempted: deepin.deepin-wm

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7v0cwqhahz3kxrrizv62lwngbscq0hgl-deepin-wm-1.9.32
shrinking /nix/store/7v0cwqhahz3kxrrizv62lwngbscq0hgl-deepin-wm-1.9.32/bin/deepin-wm
shrinking /nix/store/7v0cwqhahz3kxrrizv62lwngbscq0hgl-deepin-wm-1.9.32/lib/libdeepin-wm.so.0.0.0
shrinking /nix/store/7v0cwqhahz3kxrrizv62lwngbscq0hgl-deepin-wm-1.9.32/lib/deepin-wm/plugins/libgala-zoom.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7v0cwqhahz3kxrrizv62lwngbscq0hgl-deepin-wm-1.9.32/lib  /nix/store/7v0cwqhahz3kxrrizv62lwngbscq0hgl-deepin-wm-1.9.32/bin
patching script interpreter paths in /nix/store/7v0cwqhahz3kxrrizv62lwngbscq0hgl-deepin-wm-1.9.32
checking for references to /build in /nix/store/7v0cwqhahz3kxrrizv62lwngbscq0hgl-deepin-wm-1.9.32...
/nix/store/7v0cwqhahz3kxrrizv62lwngbscq0hgl-deepin-wm-1.9.32
```
