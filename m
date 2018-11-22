From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helm: tell Helm what version it is
Date: Thu, 22 Nov 2018 15:13:18 +0000
Message-ID: <50918.c441058935@nixpkgs.nixlore.dev>
In-Reply-To: <50918@nixpkgs.nixlore.dev>
References: <50918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50918#issuecomment-441058935
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50918&attempt_id=2c4b9de7-3370-434c-99e7-31bd7d73ee00)

The following builds were skipped because they don't evaluate on x86_64-linux: helm-kubernetes

Partial log (click to expand)
```
Cannot nix-instantiate `helm-kubernetes' because:
error: attribute 'helm-kubernetes' in selection path 'helm-kubernetes' not found

```
