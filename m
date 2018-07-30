From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: fix darwin build
Date: Mon, 30 Jul 2018 17:28:07 +0000
Message-ID: <44200.c408944773@nixpkgs.nixlore.dev>
In-Reply-To: <44200@nixpkgs.nixlore.dev>
References: <44200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44200#issuecomment-408944773
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44200&attempt_id=e68c4b9a-6148-4ba2-8558-65d82f14fc6a)

Attempted: jq

Partial log (click to expand)
```
# SKIP:  0
# XFAIL: 0
# FAIL:  0
# XPASS: 0
# ERROR: 0
============================================================================
make[3]: Leaving directory '/private/tmp/nix-build-jq-1.5.drv-0/jq-1.5'
make[2]: Leaving directory '/private/tmp/nix-build-jq-1.5.drv-0/jq-1.5'
make[1]: Leaving directory '/private/tmp/nix-build-jq-1.5.drv-0/jq-1.5'
/nix/store/6fcd8i8qkhn92bdjnjzmbs6knwry590z-jq-1.5-bin
```
