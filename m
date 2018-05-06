From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Node: Init mathjax, threejs
Date: Sun, 06 May 2018 10:03:48 +0000
Message-ID: <39405.c386868096@nixpkgs.nixlore.dev>
In-Reply-To: <39405@nixpkgs.nixlore.dev>
References: <39405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39405#issuecomment-386868096
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39405&attempt_id=817dd5c9-9bd2-4f87-9efb-011c8907393d)

Attempted: nodePackages_8_x.mathjax, nodePackages_8_x.three

Partial log (click to expand)
```
No package-lock.json file found, reconstructing...
up to date in 0.082s
post-installation fixup
patching script interpreter paths in /nix/store/vw25y9h43ykkaijay58w5dmyii70vhry-node-three-0.92.0
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
up to date in 0.07s
post-installation fixup
patching script interpreter paths in /nix/store/bygchw6naki4g88d5aj8q7sr8h6dpw1p-node-mathjax-2.7.4
/nix/store/bygchw6naki4g88d5aj8q7sr8h6dpw1p-node-mathjax-2.7.4
/nix/store/vw25y9h43ykkaijay58w5dmyii70vhry-node-three-0.92.0
```
