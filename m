From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helm: 2.8.2 -> 2.9.0
Date: Tue, 15 May 2018 20:43:31 +0000
Message-ID: <40514.c389306821@nixpkgs.nixlore.dev>
In-Reply-To: <40514@nixpkgs.nixlore.dev>
References: <40514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40514#issuecomment-389306821
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40514&attempt_id=a1750aa8-68f3-4acf-9bc2-de743a8b0905)

Attempted: kubernetes-helm

Partial log (click to expand)
```
building '/nix/store/xhv6gn7lzzbhmp8zxsbvv9vnpdmzci67-helm-2.9.0.drv'...
building
installing
linux-amd64/
linux-amd64/LICENSE
linux-amd64/helm
linux-amd64/README.md
/nix/store/8sd7p53snnl8iszbif15mkax2mivj424-stdenv-linux/setup: line 1227: /nix/store/k0n34jysfaxky40vmlgi4kgcp38rj816-helm-2.9.0/bin/helm: cannot execute binary file: Exec format error
builder for '/nix/store/xhv6gn7lzzbhmp8zxsbvv9vnpdmzci67-helm-2.9.0.drv' failed with exit code 126
[31;1merror:[0m build of '/nix/store/xhv6gn7lzzbhmp8zxsbvv9vnpdmzci67-helm-2.9.0.drv' failed
```
