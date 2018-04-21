From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRebar3 and buildMix depend less on hex registry
Date: Sat, 21 Apr 2018 21:00:27 +0000
Message-ID: <25655.c383330138@nixpkgs.nixlore.dev>
In-Reply-To: <25655@nixpkgs.nixlore.dev>
References: <25655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25655#issuecomment-383330138
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.25655&attempt_id=d1397157-d7b9-44af-9149-66e2c3ba9165)

The following builds were skipped because they don't evaluate on x86_64-darwin: hexPackages.airbrakify

Partial log (click to expand)
```
Cannot nix-instantiate `hexPackages.airbrakify' because:
[31;1merror:[0m attribute 'hexPackages' in selection path 'hexPackages.airbrakify' not found

```
