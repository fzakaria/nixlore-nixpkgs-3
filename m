From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/roundcube: add roundcube module
Date: Wed, 28 Nov 2018 17:41:55 +0000
Message-ID: <48049.c442538223@nixpkgs.nixlore.dev>
In-Reply-To: <48049@nixpkgs.nixlore.dev>
References: <48049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48049#issuecomment-442538223
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48049&attempt_id=77f7b58c-d6da-4de3-b017-23b38a6d4895)

The following builds were skipped because they don't evaluate on x86_64-linux: tests.roundcube

Partial log (click to expand)
```
Cannot nix-instantiate `tests.roundcube' because:
error: attribute 'roundcube' in selection path 'tests.roundcube' not found

```
