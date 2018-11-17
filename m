From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] desktop-file-utils: use patch for font media type
Date: Sat, 17 Nov 2018 13:25:26 +0000
Message-ID: <50493.c439616819@nixpkgs.nixlore.dev>
In-Reply-To: <50493@nixpkgs.nixlore.dev>
References: <50493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50493#issuecomment-439616819
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50493&attempt_id=891ac16c-0a5a-4b43-ba93-1332f6abb36e)

The following builds were skipped because they don't evaluate on aarch64-linux: zathura-core

Partial log (click to expand)
```
Cannot nix-instantiate `zathura-core' because:
error: attribute 'zathura-core' in selection path 'zathura-core' not found

```
