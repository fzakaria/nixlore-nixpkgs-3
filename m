From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRebar3 and buildMix depend less on hex registry
Date: Sat, 21 Apr 2018 21:00:29 +0000
Message-ID: <25655.c383330149@nixpkgs.nixlore.dev>
In-Reply-To: <25655@nixpkgs.nixlore.dev>
References: <25655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25655#issuecomment-383330149
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.25655&attempt_id=6a5af824-50da-47a4-87fa-951acebb57dc)

The following builds were skipped because they don't evaluate on x86_64-linux: hexPackages.airbrakify

Partial log (click to expand)
```
Cannot nix-instantiate `hexPackages.airbrakify' because:
[31;1merror:[0m attribute 'hexPackages' in selection path 'hexPackages.airbrakify' not found

```
