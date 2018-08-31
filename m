From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin-terminal: 3.0.0 -> 3.0.3
Date: Fri, 31 Aug 2018 19:24:30 +0000
Message-ID: <45879.c417766224@nixpkgs.nixlore.dev>
In-Reply-To: <45879@nixpkgs.nixlore.dev>
References: <45879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45879#issuecomment-417766224
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45879&attempt_id=eea5be4c-7f78-4c44-bef6-773832e02c86)

The following builds were skipped because they don't evaluate on aarch64-linux: deepin-terminal

Partial log (click to expand)
```
Cannot nix-instantiate `deepin-terminal' because:
error: attribute 'deepin-terminal' in selection path 'deepin-terminal' not found

```
