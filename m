From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/roundcube: add roundcube module
Date: Wed, 28 Nov 2018 17:43:00 +0000
Message-ID: <48049.c442538610@nixpkgs.nixlore.dev>
In-Reply-To: <48049@nixpkgs.nixlore.dev>
References: <48049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48049#issuecomment-442538610
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48049&attempt_id=6d330551-69a7-4ff0-809f-e9f8b6c8c954)

The following builds were skipped because they don't evaluate on aarch64-linux: tests.roundcube

Partial log (click to expand)
```
Cannot nix-instantiate `tests.roundcube' because:
error: attribute 'roundcube' in selection path 'tests.roundcube' not found

```
