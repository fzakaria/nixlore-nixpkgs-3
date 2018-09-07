From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helm: fix darwin hash
Date: Fri, 07 Sep 2018 20:34:12 +0000
Message-ID: <46338.c419558141@nixpkgs.nixlore.dev>
In-Reply-To: <46338@nixpkgs.nixlore.dev>
References: <46338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46338#issuecomment-419558141
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46338&attempt_id=00ef66a1-e580-48ee-8b97-a480c2fd4f64)

Attempted: kubernetes-helm

Partial log (click to expand)
```
these derivations will be built:
  /nix/store/bkh3wcwrrb0ln0p6bvw084f148xvgjkx-helm-2.10.0.drv
building '/nix/store/bkh3wcwrrb0ln0p6bvw084f148xvgjkx-helm-2.10.0.drv'...
building
installing
darwin-amd64/
darwin-amd64/LICENSE
darwin-amd64/helm
darwin-amd64/README.md
/nix/store/4naxijwq4wvkzj3d2srzbq3gf9ry12br-helm-2.10.0
```
