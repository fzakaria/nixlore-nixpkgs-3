From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helm: tell Helm what version it is
Date: Thu, 22 Nov 2018 14:55:35 +0000
Message-ID: <50918.c441054107@nixpkgs.nixlore.dev>
In-Reply-To: <50918@nixpkgs.nixlore.dev>
References: <50918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50918#issuecomment-441054107
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50918&attempt_id=ec1f347a-0aa0-48c7-bfbc-6b68efd7d1bb)

The following builds were skipped because they don't evaluate on aarch64-linux: helm-kubernetes

Partial log (click to expand)
```
Cannot nix-instantiate `helm-kubernetes' because:
error: attribute 'helm-kubernetes' in selection path 'helm-kubernetes' not found

```
