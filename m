From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] I3-easyfocus
Date: Fri, 22 Jun 2018 08:12:25 +0000
Message-ID: <42361.c399360448@nixpkgs.nixlore.dev>
In-Reply-To: <42361@nixpkgs.nixlore.dev>
References: <42361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42361#issuecomment-399360448
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42361&attempt_id=7b9051de-0fc2-4601-8287-5ae07fda3a00)

Attempted: i3-easyfocus, i3ipc-glib

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6wxs9d33k8bakv2mhsch5mpzlmx7jd78-i3easyfocus-20180622
shrinking /nix/store/6wxs9d33k8bakv2mhsch5mpzlmx7jd78-i3easyfocus-20180622/bin/i3-easyfocus
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6wxs9d33k8bakv2mhsch5mpzlmx7jd78-i3easyfocus-20180622/bin
patching script interpreter paths in /nix/store/6wxs9d33k8bakv2mhsch5mpzlmx7jd78-i3easyfocus-20180622
checking for references to /build in /nix/store/6wxs9d33k8bakv2mhsch5mpzlmx7jd78-i3easyfocus-20180622...
/nix/store/6wxs9d33k8bakv2mhsch5mpzlmx7jd78-i3easyfocus-20180622
/nix/store/0zl9bwqqcx0wzpdx1wqqf0z4km6c1m4f-i3ipc-glib-0.6.0
```
