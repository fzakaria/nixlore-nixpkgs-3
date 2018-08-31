From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin-icon-theme: 15.12.52 -> 15.12.59
Date: Fri, 31 Aug 2018 16:42:55 +0000
Message-ID: <45876.c417722930@nixpkgs.nixlore.dev>
In-Reply-To: <45876@nixpkgs.nixlore.dev>
References: <45876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45876#issuecomment-417722930
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45876&attempt_id=05b7c6a6-b835-41df-bbcd-07c9cd23ff59)

The following builds were skipped because they don't evaluate on x86_64-linux: deepin.deepin-icon-theme

Partial log (click to expand)
```
Cannot nix-instantiate `deepin.deepin-icon-theme' because:
GC Warning: Failed to expand heap by 10737418240 bytes
Can't start up: not enough memory

```
