From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helm: tell Helm what version it is
Date: Thu, 22 Nov 2018 15:13:44 +0000
Message-ID: <50918.c441059041@nixpkgs.nixlore.dev>
In-Reply-To: <50918@nixpkgs.nixlore.dev>
References: <50918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50918#issuecomment-441059041
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50918&attempt_id=ef2a47cb-76a2-49a1-b652-1ba4b21062e7)

The following builds were skipped because they don't evaluate on x86_64-darwin: helm-kubernetes

Partial log (click to expand)
```
Cannot nix-instantiate `helm-kubernetes' because:
error: attribute 'helm-kubernetes' in selection path 'helm-kubernetes' not found

```
