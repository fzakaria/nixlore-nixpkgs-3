From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] procps-ng: Use official release tarballs, fix version.
Date: Thu, 26 Apr 2018 15:53:05 +0000
Message-ID: <39556.c384693029@nixpkgs.nixlore.dev>
In-Reply-To: <39556@nixpkgs.nixlore.dev>
References: <39556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39556#issuecomment-384693029
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39556&attempt_id=267081ac-2c37-4dcb-b1af-d4e801c96024)

Attempted: procps-ng

Partial log (click to expand)
```
shrinking /nix/store/ray8qyjnz8kxnbvlykrphinwa8n7nl1x-procps-3.3.14/bin/free
shrinking /nix/store/ray8qyjnz8kxnbvlykrphinwa8n7nl1x-procps-3.3.14/bin/ps
shrinking /nix/store/ray8qyjnz8kxnbvlykrphinwa8n7nl1x-procps-3.3.14/lib/libprocps.so.6.1.0
gzipping man pages under /nix/store/ray8qyjnz8kxnbvlykrphinwa8n7nl1x-procps-3.3.14/share/man/
strip is /nix/store/i3k26ygq416sr5ng9f87041f3zcid9di-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ray8qyjnz8kxnbvlykrphinwa8n7nl1x-procps-3.3.14/lib  /nix/store/ray8qyjnz8kxnbvlykrphinwa8n7nl1x-procps-3.3.14/bin  /nix/store/ray8qyjnz8kxnbvlykrphinwa8n7nl1x-procps-3.3.14/sbin
patching script interpreter paths in /nix/store/ray8qyjnz8kxnbvlykrphinwa8n7nl1x-procps-3.3.14
checking for references to /build in /nix/store/ray8qyjnz8kxnbvlykrphinwa8n7nl1x-procps-3.3.14...
moving /nix/store/ray8qyjnz8kxnbvlykrphinwa8n7nl1x-procps-3.3.14/sbin/* to /nix/store/ray8qyjnz8kxnbvlykrphinwa8n7nl1x-procps-3.3.14/bin
/nix/store/ray8qyjnz8kxnbvlykrphinwa8n7nl1x-procps-3.3.14
```
