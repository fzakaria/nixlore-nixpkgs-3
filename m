From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usbredir: 0.7.1 -> 0.8.0
Date: Wed, 08 Aug 2018 05:13:14 +0000
Message-ID: <44670.c411287508@nixpkgs.nixlore.dev>
In-Reply-To: <44670@nixpkgs.nixlore.dev>
References: <44670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44670#issuecomment-411287508
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44670&attempt_id=41836a71-0011-49a8-b878-c981ff91aaec)

Attempted: usbredir

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/k1il0a66gww5a3msn04ngds1xnvvhhai-usbredir-0.8.0/lib  /nix/store/k1il0a66gww5a3msn04ngds1xnvvhhai-usbredir-0.8.0/sbin
patching script interpreter paths in /nix/store/k1il0a66gww5a3msn04ngds1xnvvhhai-usbredir-0.8.0
checking for references to /build in /nix/store/k1il0a66gww5a3msn04ngds1xnvvhhai-usbredir-0.8.0...
moving /nix/store/k1il0a66gww5a3msn04ngds1xnvvhhai-usbredir-0.8.0/sbin/* to /nix/store/k1il0a66gww5a3msn04ngds1xnvvhhai-usbredir-0.8.0/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/7v3spyhdmkc5iwyas1azy6m08xbhzfxh-usbredir-0.8.0-dev
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7v3spyhdmkc5iwyas1azy6m08xbhzfxh-usbredir-0.8.0-dev/lib
patching script interpreter paths in /nix/store/7v3spyhdmkc5iwyas1azy6m08xbhzfxh-usbredir-0.8.0-dev
checking for references to /build in /nix/store/7v3spyhdmkc5iwyas1azy6m08xbhzfxh-usbredir-0.8.0-dev...
/nix/store/k1il0a66gww5a3msn04ngds1xnvvhhai-usbredir-0.8.0
```
