From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webhook: init at 2.6.8
Date: Sat, 06 Oct 2018 03:41:04 +0000
Message-ID: <47911.c427542817@nixpkgs.nixlore.dev>
In-Reply-To: <47911@nixpkgs.nixlore.dev>
References: <47911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47911#issuecomment-427542817
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47911&attempt_id=083f7bef-d2e0-40fc-900c-59677f52b49e)

Attempted: webhook

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/y4j7ar0xp06zdnicdw7p6vblqnjpgw4g-webhook-2.6.8-bin
shrinking /nix/store/y4j7ar0xp06zdnicdw7p6vblqnjpgw4g-webhook-2.6.8-bin/bin/webhook
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y4j7ar0xp06zdnicdw7p6vblqnjpgw4g-webhook-2.6.8-bin/bin
patching script interpreter paths in /nix/store/y4j7ar0xp06zdnicdw7p6vblqnjpgw4g-webhook-2.6.8-bin
checking for references to /build in /nix/store/y4j7ar0xp06zdnicdw7p6vblqnjpgw4g-webhook-2.6.8-bin...
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
/nix/store/y4j7ar0xp06zdnicdw7p6vblqnjpgw4g-webhook-2.6.8-bin
```
