From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.catalogue: 0.0.8 -> 0.2.0
Date: Fri, 10 Jan 2020 18:11:02 +0000
Message-ID: <77183.r341333956@nixpkgs.nixlore.dev>
In-Reply-To: <77183@nixpkgs.nixlore.dev>
References: <77183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77183#pullrequestreview-341333956
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on master
```
[6 built (1 failed), 0.0 MiB DL]
error: build of '/nix/store/j3fk4ra21f9z706ksz9yhqzkcm39k044-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/77183
2 package failed to build:
python38Packages.spacy python38Packages.textacy

5 package built:
python27Packages.catalogue python37Packages.catalogue python37Packages.spacy python37Packages.textacy python38Packages.catalogue
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
