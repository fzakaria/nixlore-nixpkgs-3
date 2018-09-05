From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spacy: Fix build
Date: Wed, 05 Sep 2018 09:25:30 +0000
Message-ID: <46090.c418663111@nixpkgs.nixlore.dev>
In-Reply-To: <46090@nixpkgs.nixlore.dev>
References: <46090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46090#issuecomment-418663111
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46090&attempt_id=c93a64b8-a851-47df-916b-4231c220728c)

The following builds were skipped because they don't evaluate on aarch64-linux: spacy, thinc

Partial log (click to expand)
```
Cannot nix-instantiate `spacy' because:
error: attribute 'spacy' in selection path 'spacy' not found

Cannot nix-instantiate `thinc' because:
error: attribute 'thinc' in selection path 'thinc' not found

```
