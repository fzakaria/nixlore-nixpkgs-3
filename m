From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hcloud: 1.6.0 -> 1.6.1
Date: Mon, 27 Aug 2018 20:20:36 +0000
Message-ID: <45681.c416355260@nixpkgs.nixlore.dev>
In-Reply-To: <45681@nixpkgs.nixlore.dev>
References: <45681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45681#issuecomment-416355260
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45681&attempt_id=a180598c-bfee-4ca6-adaa-a17bb1d198a0)

The following builds were skipped because they don't evaluate on aarch64-linux: hdcloud

Partial log (click to expand)
```
Cannot nix-instantiate `hdcloud' because:
error: attribute 'hdcloud' in selection path 'hdcloud' not found

```
