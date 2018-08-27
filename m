From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hcloud: 1.6.0 -> 1.6.1
Date: Mon, 27 Aug 2018 21:11:13 +0000
Message-ID: <45681.c416370106@nixpkgs.nixlore.dev>
In-Reply-To: <45681@nixpkgs.nixlore.dev>
References: <45681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45681#issuecomment-416370106
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45681&attempt_id=9d882bf5-2766-4e9b-86a0-8186399ce758)

The following builds were skipped because they don't evaluate on x86_64-darwin: hdcloud

Partial log (click to expand)
```
Cannot nix-instantiate `hdcloud' because:
error: attribute 'hdcloud' in selection path 'hdcloud' not found

```
