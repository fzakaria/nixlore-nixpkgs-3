From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerdp: 2.0.0-rc1 -> 2.0.0-rc2
Date: Thu, 19 Apr 2018 13:54:00 +0000
Message-ID: <39131.c382744506@nixpkgs.nixlore.dev>
In-Reply-To: <39131@nixpkgs.nixlore.dev>
References: <39131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39131#issuecomment-382744506
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39131&attempt_id=e9b72a67-d880-43f6-b3ef-b6d137b844b7)

Attempted: freerdp

Partial log (click to expand)
```
shrinking /nix/store/5x8ydwqpay4llq7bf8dzfmg95c1kvfa4-freerdp-2.0.0-rc2/bin/winpr-makecert
shrinking /nix/store/5x8ydwqpay4llq7bf8dzfmg95c1kvfa4-freerdp-2.0.0-rc2/bin/winpr-hash
shrinking /nix/store/5x8ydwqpay4llq7bf8dzfmg95c1kvfa4-freerdp-2.0.0-rc2/bin/xfreerdp
shrinking /nix/store/5x8ydwqpay4llq7bf8dzfmg95c1kvfa4-freerdp-2.0.0-rc2/bin/wlfreerdp
shrinking /nix/store/5x8ydwqpay4llq7bf8dzfmg95c1kvfa4-freerdp-2.0.0-rc2/bin/freerdp-shadow-cli
gzipping man pages under /nix/store/5x8ydwqpay4llq7bf8dzfmg95c1kvfa4-freerdp-2.0.0-rc2/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5x8ydwqpay4llq7bf8dzfmg95c1kvfa4-freerdp-2.0.0-rc2/lib  /nix/store/5x8ydwqpay4llq7bf8dzfmg95c1kvfa4-freerdp-2.0.0-rc2/bin
patching script interpreter paths in /nix/store/5x8ydwqpay4llq7bf8dzfmg95c1kvfa4-freerdp-2.0.0-rc2
checking for references to /build in /nix/store/5x8ydwqpay4llq7bf8dzfmg95c1kvfa4-freerdp-2.0.0-rc2...
```
