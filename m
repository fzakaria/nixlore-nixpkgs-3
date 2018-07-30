From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: fix darwin build
Date: Mon, 30 Jul 2018 14:18:47 +0000
Message-ID: <44200.c408879789@nixpkgs.nixlore.dev>
In-Reply-To: <44200@nixpkgs.nixlore.dev>
References: <44200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44200#issuecomment-408879789
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44200&attempt_id=70a7bcfe-2b28-479c-a09f-7640c5c27f13)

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
/nix/store/mh9f4wjwq9y6sdlxkqv8db367v1hvnfm-jq-1.5
```
