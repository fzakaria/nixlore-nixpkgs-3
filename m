From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: fix darwin build
Date: Mon, 30 Jul 2018 17:28:31 +0000
Message-ID: <44200.c408944904@nixpkgs.nixlore.dev>
In-Reply-To: <44200@nixpkgs.nixlore.dev>
References: <44200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44200#issuecomment-408944904
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44200&attempt_id=b0af83c1-8103-4b37-b8da-b8fbcaa7e848)

Attempted: jq

Partial log (click to expand)
```
# SKIP:  0
# XFAIL: 0
# FAIL:  0
# XPASS: 0
# ERROR: 0
============================================================================
make[3]: Leaving directory '/build/jq-1.5'
make[2]: Leaving directory '/build/jq-1.5'
make[1]: Leaving directory '/build/jq-1.5'
/nix/store/z9w7l1zgsd2pijzpz9b7mkm8kps08dsx-jq-1.5-bin
```
