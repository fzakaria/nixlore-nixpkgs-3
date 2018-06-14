From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helm: 2.9.0 -> 2.9.1
Date: Thu, 14 Jun 2018 12:12:57 +0000
Message-ID: <42002.c397272393@nixpkgs.nixlore.dev>
In-Reply-To: <42002@nixpkgs.nixlore.dev>
References: <42002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42002#issuecomment-397272393
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42002&attempt_id=e3e540bf-5acb-4c75-93d3-2e5d7abf85e1)

Attempted: kubernetes-helm

Partial log (click to expand)
```
building '/nix/store/zf97hbkv7xm36x4wcldwq8lqh5ylx9f3-helm-2.9.1.drv'...
building
installing
linux-amd64/
linux-amd64/README.md
linux-amd64/helm
linux-amd64/LICENSE
/nix/store/y3k7a4aizpfh4cvzm17wlvs0fwcdv4jf-stdenv-linux/setup: line 1288: /nix/store/dblzvl6xi9qg14cl2rhmwpb6kavhqwjd-helm-2.9.1/bin/helm: cannot execute binary file: Exec format error
builder for '/nix/store/zf97hbkv7xm36x4wcldwq8lqh5ylx9f3-helm-2.9.1.drv' failed with exit code 126
error: build of '/nix/store/zf97hbkv7xm36x4wcldwq8lqh5ylx9f3-helm-2.9.1.drv' failed
```
