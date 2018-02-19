From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ppl: fix build
Date: Mon, 19 Feb 2018 18:07:28 +0000
Message-ID: <35192.c366767646@nixpkgs.nixlore.dev>
In-Reply-To: <35192@nixpkgs.nixlore.dev>
References: <35192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35192#issuecomment-366767646
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35192&attempt_id=c0db0b84-50fd-4875-9feb-9becb5dc9002)

Partial log (click to expand)
```
shrinking /nix/store/376r3r9zsbrn2f86i3jv83bq0m5sbya4-ppl-1.2/bin/ppl_lcdd
shrinking /nix/store/376r3r9zsbrn2f86i3jv83bq0m5sbya4-ppl-1.2/bin/ppl-config
shrinking /nix/store/376r3r9zsbrn2f86i3jv83bq0m5sbya4-ppl-1.2/lib/libppl_c.so.4.0.0
shrinking /nix/store/376r3r9zsbrn2f86i3jv83bq0m5sbya4-ppl-1.2/lib/libppl.so.14.0.0
gzipping man pages under /nix/store/376r3r9zsbrn2f86i3jv83bq0m5sbya4-ppl-1.2/share/man/
strip is /nix/store/skd6ix5ipkyhxzq7naylj4digawakl4j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/376r3r9zsbrn2f86i3jv83bq0m5sbya4-ppl-1.2/lib  /nix/store/376r3r9zsbrn2f86i3jv83bq0m5sbya4-ppl-1.2/bin
patching script interpreter paths in /nix/store/376r3r9zsbrn2f86i3jv83bq0m5sbya4-ppl-1.2
checking for references to /build in /nix/store/376r3r9zsbrn2f86i3jv83bq0m5sbya4-ppl-1.2...
/nix/store/376r3r9zsbrn2f86i3jv83bq0m5sbya4-ppl-1.2
```
