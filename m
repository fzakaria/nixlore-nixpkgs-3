From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gitea: fix mysql issue, add mysql socket auth, and add a nixos test
Date: Wed, 07 Nov 2018 08:09:35 +0000
Message-ID: <49814.c436538860@nixpkgs.nixlore.dev>
In-Reply-To: <49814@nixpkgs.nixlore.dev>
References: <49814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49814#issuecomment-436538860
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49814&attempt_id=b9ca104d-eda3-4268-8472-b93408200547)

The following builds were skipped because they don't evaluate on x86_64-linux: tests.gitea

Partial log (click to expand)
```
Cannot nix-instantiate `tests.gitea' because:
error: attribute 'gitea' in selection path 'tests.gitea' not found

```
