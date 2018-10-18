From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radiotray-ng: 0.2.3 -> 0.2.4
Date: Thu, 18 Oct 2018 15:56:40 +0000
Message-ID: <48670.c431064285@nixpkgs.nixlore.dev>
In-Reply-To: <48670@nixpkgs.nixlore.dev>
References: <48670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48670#issuecomment-431064285
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48670&attempt_id=863f24c5-1cb1-4733-aa19-595d8e39cea7)

Attempted: radiotray-ng

Partial log (click to expand)
```
Wrapping program /nix/store/vz6kijjyhbqgklg9fnhbasd1mz3z4rb1-radiotray-ng-0.2.4/bin/radiotray-ng
shrinking RPATHs of ELF executables and libraries in /nix/store/vz6kijjyhbqgklg9fnhbasd1mz3z4rb1-radiotray-ng-0.2.4
shrinking /nix/store/vz6kijjyhbqgklg9fnhbasd1mz3z4rb1-radiotray-ng-0.2.4/bin/.radiotray-ng-wrapped
shrinking /nix/store/vz6kijjyhbqgklg9fnhbasd1mz3z4rb1-radiotray-ng-0.2.4/bin/.rtng-bookmark-editor-wrapped
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vz6kijjyhbqgklg9fnhbasd1mz3z4rb1-radiotray-ng-0.2.4/bin
patching script interpreter paths in /nix/store/vz6kijjyhbqgklg9fnhbasd1mz3z4rb1-radiotray-ng-0.2.4
/nix/store/vz6kijjyhbqgklg9fnhbasd1mz3z4rb1-radiotray-ng-0.2.4/bin/..rt2rtng-wrapped-wrapped: interpreter directive changed from "/usr/bin/env python2.7" to "/nix/store/74b1xd5srd6ja54xwznvbrd5hcfl6k1n-python-2.7.15/bin/python2.7"
checking for references to /build in /nix/store/vz6kijjyhbqgklg9fnhbasd1mz3z4rb1-radiotray-ng-0.2.4...
/nix/store/vz6kijjyhbqgklg9fnhbasd1mz3z4rb1-radiotray-ng-0.2.4
```
