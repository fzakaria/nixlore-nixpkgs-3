From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRebar3 and buildMix depend less on hex registry
Date: Sat, 21 Apr 2018 21:01:07 +0000
Message-ID: <25655.c383330238@nixpkgs.nixlore.dev>
In-Reply-To: <25655@nixpkgs.nixlore.dev>
References: <25655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25655#issuecomment-383330238
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.25655&attempt_id=b971dcd8-edde-481d-9900-2dd02652a119)

The following builds were skipped because they don't evaluate on aarch64-linux: hexPackages.airbrakify

Partial log (click to expand)
```
Cannot nix-instantiate `hexPackages.airbrakify' because:
[31;1merror:[0m attribute 'hexPackages' in selection path 'hexPackages.airbrakify' not found

```
