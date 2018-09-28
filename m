From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phraseapp: 1.6.0 -> 1.11.0
Date: Fri, 28 Sep 2018 21:36:21 +0000
Message-ID: <46972.c425573065@nixpkgs.nixlore.dev>
In-Reply-To: <46972@nixpkgs.nixlore.dev>
References: <46972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46972#issuecomment-425573065
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46972&attempt_id=40af9aa7-b4ea-4e6c-8093-6d9513af48fb)

Attempted: phraseapp-client

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i828939ykwqql84ppqqnrf81p1rbnzsm-phraseapp-client-1.11.0-bin
shrinking /nix/store/i828939ykwqql84ppqqnrf81p1rbnzsm-phraseapp-client-1.11.0-bin/bin/phraseapp-client
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i828939ykwqql84ppqqnrf81p1rbnzsm-phraseapp-client-1.11.0-bin/bin
patching script interpreter paths in /nix/store/i828939ykwqql84ppqqnrf81p1rbnzsm-phraseapp-client-1.11.0-bin
checking for references to /build in /nix/store/i828939ykwqql84ppqqnrf81p1rbnzsm-phraseapp-client-1.11.0-bin...
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
/nix/store/i828939ykwqql84ppqqnrf81p1rbnzsm-phraseapp-client-1.11.0-bin
```
