From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lollypop-portal: add python3
Date: Tue, 18 Sep 2018 18:20:24 +0000
Message-ID: <46849.c422496488@nixpkgs.nixlore.dev>
In-Reply-To: <46849@nixpkgs.nixlore.dev>
References: <46849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46849#issuecomment-422496488
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46849&attempt_id=8ce6f62e-7d51-4dca-a6d0-66226be8e097)

Attempted: lollypop-portal

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/0gl26i8njx6nl50l2a4l2b7gc6ywd0k4-lollypop-portal-0.9.7/libexec/lollypop-portal
shrinking RPATHs of ELF executables and libraries in /nix/store/0gl26i8njx6nl50l2a4l2b7gc6ywd0k4-lollypop-portal-0.9.7
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0gl26i8njx6nl50l2a4l2b7gc6ywd0k4-lollypop-portal-0.9.7/libexec
patching script interpreter paths in /nix/store/0gl26i8njx6nl50l2a4l2b7gc6ywd0k4-lollypop-portal-0.9.7
/nix/store/0gl26i8njx6nl50l2a4l2b7gc6ywd0k4-lollypop-portal-0.9.7/libexec/.lollypop-portal-wrapped: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/sb88r9crdhinhkm6vpxwzf5zmij86p8v-python3-3.6.6/bin/python3"
checking for references to /build in /nix/store/0gl26i8njx6nl50l2a4l2b7gc6ywd0k4-lollypop-portal-0.9.7...
/nix/store/0gl26i8njx6nl50l2a4l2b7gc6ywd0k4-lollypop-portal-0.9.7
```
