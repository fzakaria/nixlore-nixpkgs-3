From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminology: 1.1.1 -> 1.2.0
Date: Thu, 03 May 2018 12:10:56 +0000
Message-ID: <39898.c386274231@nixpkgs.nixlore.dev>
In-Reply-To: <39898@nixpkgs.nixlore.dev>
References: <39898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39898#issuecomment-386274231
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39898&attempt_id=73082ef6-15c6-4201-8ea1-ce7c0224dbdc)

The following builds were skipped because they don't evaluate on x86_64-linux: terminology

Partial log (click to expand)
```
Cannot nix-instantiate `terminology' because:
error: attribute 'terminology' in selection path 'terminology' not found

```
