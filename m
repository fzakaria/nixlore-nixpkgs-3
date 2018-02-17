From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] solc: enable shared libs
Date: Sat, 17 Feb 2018 10:20:03 +0000
Message-ID: <33937.c366431576@nixpkgs.nixlore.dev>
In-Reply-To: <33937@nixpkgs.nixlore.dev>
References: <33937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33937#issuecomment-366431576
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33937&attempt_id=293ee675-8bfd-439c-9017-d81c2029061d)

Partial log (click to expand)
```
shrinking /nix/store/rbfcgw8kdm076y93kwbixhk9fd4abfyk-solc-0.4.19/lib/libdevcore.so
strip is /nix/store/skd6ix5ipkyhxzq7naylj4digawakl4j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/rbfcgw8kdm076y93kwbixhk9fd4abfyk-solc-0.4.19/lib  /nix/store/rbfcgw8kdm076y93kwbixhk9fd4abfyk-solc-0.4.19/bin
patching script interpreter paths in /nix/store/rbfcgw8kdm076y93kwbixhk9fd4abfyk-solc-0.4.19
checking for references to /build in /nix/store/rbfcgw8kdm076y93kwbixhk9fd4abfyk-solc-0.4.19...
shrinking RPATHs of ELF executables and libraries in /nix/store/b8ixhzl6yj2r3ymy4p4w50xa46hknwj4-solc-0.4.19-dev
strip is /nix/store/skd6ix5ipkyhxzq7naylj4digawakl4j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/b8ixhzl6yj2r3ymy4p4w50xa46hknwj4-solc-0.4.19-dev
checking for references to /build in /nix/store/b8ixhzl6yj2r3ymy4p4w50xa46hknwj4-solc-0.4.19-dev...
/nix/store/rbfcgw8kdm076y93kwbixhk9fd4abfyk-solc-0.4.19
```
