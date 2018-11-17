From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] desktop-file-utils: use patch for font media type
Date: Sat, 17 Nov 2018 13:24:50 +0000
Message-ID: <50493.c439616789@nixpkgs.nixlore.dev>
In-Reply-To: <50493@nixpkgs.nixlore.dev>
References: <50493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50493#issuecomment-439616789
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50493&attempt_id=a87b0ecf-c35c-49b3-99c5-254b16980bf8)

The following builds were skipped because they don't evaluate on aarch64-linux: zathura-core

Partial log (click to expand)
```
Cannot nix-instantiate `zathura-core' because:
error: attribute 'zathura-core' in selection path 'zathura-core' not found

```
