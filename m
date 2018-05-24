From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openbox: fix wrapping of openbox-xdg-autostart
Date: Thu, 24 May 2018 00:24:26 +0000
Message-ID: <41006.c391545195@nixpkgs.nixlore.dev>
In-Reply-To: <41006@nixpkgs.nixlore.dev>
References: <41006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41006#issuecomment-391545195
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41006&attempt_id=a72d0352-a5ff-41d4-b161-42862f32c21c)

Attempted: openbox

Partial log (click to expand)
```
gzipping man pages under /nix/store/65yp4qnlrmi41kxk77yhwid9p8fjlsaj-openbox-3.6.1/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/65yp4qnlrmi41kxk77yhwid9p8fjlsaj-openbox-3.6.1/lib  /nix/store/65yp4qnlrmi41kxk77yhwid9p8fjlsaj-openbox-3.6.1/libexec  /nix/store/65yp4qnlrmi41kxk77yhwid9p8fjlsaj-openbox-3.6.1/bin
patching script interpreter paths in /nix/store/65yp4qnlrmi41kxk77yhwid9p8fjlsaj-openbox-3.6.1
/nix/store/65yp4qnlrmi41kxk77yhwid9p8fjlsaj-openbox-3.6.1/libexec/openbox-autostart: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/65yp4qnlrmi41kxk77yhwid9p8fjlsaj-openbox-3.6.1/bin/.openbox-session-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/65yp4qnlrmi41kxk77yhwid9p8fjlsaj-openbox-3.6.1/bin/.openbox-kde-session-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/65yp4qnlrmi41kxk77yhwid9p8fjlsaj-openbox-3.6.1/bin/.openbox-gnome-session-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/65yp4qnlrmi41kxk77yhwid9p8fjlsaj-openbox-3.6.1...
/nix/store/65yp4qnlrmi41kxk77yhwid9p8fjlsaj-openbox-3.6.1
```
