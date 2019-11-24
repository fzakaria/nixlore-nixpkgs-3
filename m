From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spaCy 2.2.3 and required dependency updates
Date: Sun, 24 Nov 2019 19:18:21 +0000
Message-ID: <73912.r321979725@nixpkgs.nixlore.dev>
In-Reply-To: <73912@nixpkgs.nixlore.dev>
References: <73912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73912#pullrequestreview-321979725
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS (failures are unrelated to PR)
diff LGTM
commits LGTM

```
[14 built (1 failed), 58 copied (124.0 MiB), 24.4 MiB DL]
error: build of '/nix/store/7m40pcb7rlln9sx8x4nxfihcgdccqbn0-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/73912
2 package failed to build:
python38Packages.spacy python38Packages.textacy

11 package were built:
python27Packages.catalogue python27Packages.thinc python27Packages.wasabi python37Packages.catalogue python37Packages.spacy python37Packages.textacy python37Packages.thinc python37Packages.wasabi python38Packages.catalogue python38Packages.thinc python38Packages.wasabi
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
