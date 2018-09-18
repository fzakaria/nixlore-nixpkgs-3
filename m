From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] czmq: 4.0.2 -> 4.1.1
Date: Tue, 18 Sep 2018 19:57:08 +0000
Message-ID: <46855.c422529693@nixpkgs.nixlore.dev>
In-Reply-To: <46855@nixpkgs.nixlore.dev>
References: <46855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46855#issuecomment-422529693
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46855&attempt_id=dfbf5139-26b3-4a7f-b719-c11e4be42a70)

Attempted: czmq

Partial log (click to expand)
```
make[1]: Leaving directory '/build/czmq-4.1.1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/b4s8n6vbgw76s6hvkh196aifhz0f8sl0-czmq-4.1.1
shrinking /nix/store/b4s8n6vbgw76s6hvkh196aifhz0f8sl0-czmq-4.1.1/bin/zmakecert
shrinking /nix/store/b4s8n6vbgw76s6hvkh196aifhz0f8sl0-czmq-4.1.1/lib/libczmq.so.4.1.1
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b4s8n6vbgw76s6hvkh196aifhz0f8sl0-czmq-4.1.1/lib  /nix/store/b4s8n6vbgw76s6hvkh196aifhz0f8sl0-czmq-4.1.1/bin
patching script interpreter paths in /nix/store/b4s8n6vbgw76s6hvkh196aifhz0f8sl0-czmq-4.1.1
checking for references to /build in /nix/store/b4s8n6vbgw76s6hvkh196aifhz0f8sl0-czmq-4.1.1...
/nix/store/b4s8n6vbgw76s6hvkh196aifhz0f8sl0-czmq-4.1.1
```
