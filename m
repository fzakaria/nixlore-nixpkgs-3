From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smcroute: 2.3.1 -> 2.4.0
Date: Wed, 28 Feb 2018 04:12:57 +0000
Message-ID: <36024.c369115878@nixpkgs.nixlore.dev>
In-Reply-To: <36024@nixpkgs.nixlore.dev>
References: <36024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36024#issuecomment-369115878
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36024&attempt_id=129cd39b-9ea5-46ab-b431-befb2fc66ab9)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/7i72915zqm0xq840hj0qr6ff57syljc9-smcroute-2.4.0
shrinking /nix/store/7i72915zqm0xq840hj0qr6ff57syljc9-smcroute-2.4.0/sbin/smcroutectl
shrinking /nix/store/7i72915zqm0xq840hj0qr6ff57syljc9-smcroute-2.4.0/sbin/smcrouted
gzipping man pages under /nix/store/7i72915zqm0xq840hj0qr6ff57syljc9-smcroute-2.4.0/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7i72915zqm0xq840hj0qr6ff57syljc9-smcroute-2.4.0/sbin 
patching script interpreter paths in /nix/store/7i72915zqm0xq840hj0qr6ff57syljc9-smcroute-2.4.0
checking for references to /tmp/nix-build-smcroute-2.4.0.drv-0 in /nix/store/7i72915zqm0xq840hj0qr6ff57syljc9-smcroute-2.4.0...
moving /nix/store/7i72915zqm0xq840hj0qr6ff57syljc9-smcroute-2.4.0/sbin/* to /nix/store/7i72915zqm0xq840hj0qr6ff57syljc9-smcroute-2.4.0/bin
/nix/store/7i72915zqm0xq840hj0qr6ff57syljc9-smcroute-2.4.0
```
