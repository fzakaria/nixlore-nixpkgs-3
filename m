From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdesktop: support opening urls under wayland
Date: Tue, 25 Sep 2018 19:48:51 +0000
Message-ID: <47351.c424477612@nixpkgs.nixlore.dev>
In-Reply-To: <47351@nixpkgs.nixlore.dev>
References: <47351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47351#issuecomment-424477612
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47351&attempt_id=57494f90-6ec2-4689-83c9-6640395dc8b5)

Attempted: tdesktop

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mgac6sjf9jq0m76cj5j33ys0pag8w1f0-telegram-desktop-1.3.14
shrinking /nix/store/mgac6sjf9jq0m76cj5j33ys0pag8w1f0-telegram-desktop-1.3.14/bin/telegram-desktop
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mgac6sjf9jq0m76cj5j33ys0pag8w1f0-telegram-desktop-1.3.14/bin
patching script interpreter paths in /nix/store/mgac6sjf9jq0m76cj5j33ys0pag8w1f0-telegram-desktop-1.3.14
checking for references to /build in /nix/store/mgac6sjf9jq0m76cj5j33ys0pag8w1f0-telegram-desktop-1.3.14...
postPatchMkspecs
postPatchMkspecs
/nix/store/mgac6sjf9jq0m76cj5j33ys0pag8w1f0-telegram-desktop-1.3.14
```
