From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thinc: fix darwin build
Date: Wed, 05 Sep 2018 13:00:32 +0000
Message-ID: <46092.c418721526@nixpkgs.nixlore.dev>
In-Reply-To: <46092@nixpkgs.nixlore.dev>
References: <46092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46092#issuecomment-418721526
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46092&attempt_id=8e8b0c3c-56f7-4531-ac1b-84539a679740)

The following builds were skipped because they don't evaluate on x86_64-linux: thinc

Partial log (click to expand)
```
Cannot nix-instantiate `thinc' because:
error: attribute 'thinc' in selection path 'thinc' not found

```
