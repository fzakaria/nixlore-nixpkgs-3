From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mandoc: 1.13.4 -> 1.14.4
Date: Mon, 27 Aug 2018 07:23:32 +0000
Message-ID: <45642.c416138612@nixpkgs.nixlore.dev>
In-Reply-To: <45642@nixpkgs.nixlore.dev>
References: <45642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45642#issuecomment-416138612
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45642&attempt_id=3d4c7957-6f1b-46f8-b082-d4507b473d93)

Attempted: mandoc

Partial log (click to expand)
```
shrinking /nix/store/603aq888x9q6pczpnpph4pkcm8c46gf5-mandoc-1.14.4/bin/soelim
shrinking /nix/store/603aq888x9q6pczpnpph4pkcm8c46gf5-mandoc-1.14.4/bin/demandoc
shrinking /nix/store/603aq888x9q6pczpnpph4pkcm8c46gf5-mandoc-1.14.4/bin/mandoc
gzipping man pages under /nix/store/603aq888x9q6pczpnpph4pkcm8c46gf5-mandoc-1.14.4/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/603aq888x9q6pczpnpph4pkcm8c46gf5-mandoc-1.14.4/bin  /nix/store/603aq888x9q6pczpnpph4pkcm8c46gf5-mandoc-1.14.4/sbin
patching script interpreter paths in /nix/store/603aq888x9q6pczpnpph4pkcm8c46gf5-mandoc-1.14.4
checking for references to /build in /nix/store/603aq888x9q6pczpnpph4pkcm8c46gf5-mandoc-1.14.4...
moving /nix/store/603aq888x9q6pczpnpph4pkcm8c46gf5-mandoc-1.14.4/sbin/* to /nix/store/603aq888x9q6pczpnpph4pkcm8c46gf5-mandoc-1.14.4/bin
/nix/store/603aq888x9q6pczpnpph4pkcm8c46gf5-mandoc-1.14.4
```
