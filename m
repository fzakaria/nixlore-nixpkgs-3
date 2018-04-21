From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peercoin: init 0.6.2
Date: Sat, 21 Apr 2018 20:54:18 +0000
Message-ID: <26508.c383329222@nixpkgs.nixlore.dev>
In-Reply-To: <26508@nixpkgs.nixlore.dev>
References: <26508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26508#issuecomment-383329222
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.26508&attempt_id=cb30e62f-3e10-49b2-960d-4a6893c25d53)

The following builds were skipped because they don't evaluate on aarch64-linux: peercoin

Partial log (click to expand)
```
Cannot nix-instantiate `peercoin' because:
[31;1merror:[0m attribute 'peercoin' in selection path 'peercoin' not found

```
