From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.wasabi: 0.4.2 -> 0.6.0
Date: Tue, 07 Jan 2020 17:49:39 +0000
Message-ID: <77225.r339400357@nixpkgs.nixlore.dev>
In-Reply-To: <77225@nixpkgs.nixlore.dev>
References: <77225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77225#pullrequestreview-339400357
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

python38Packages.spacy is broken on master
```
[9 built (1 failed), 38 copied (86.0 MiB), 21.4 MiB DL]
error: build of '/nix/store/r5l5yhjh4ffc62b726qxssqnliicrygz-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/77225
2 package failed to build:
python38Packages.spacy python38Packages.textacy

8 package built:
python27Packages.thinc python27Packages.wasabi python37Packages.spacy python37Packages.textacy python37Packages.thinc python37Packages.wasabi python38Packages.thinc python38Packages.wasabi
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
