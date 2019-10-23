From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.plac: 1.0.0 -> 1.1.0
Date: Wed, 23 Oct 2019 17:55:48 +0000
Message-ID: <71841.r306080077@nixpkgs.nixlore.dev>
In-Reply-To: <71841@nixpkgs.nixlore.dev>
References: <71841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71841#pullrequestreview-306080077
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS (failures are unrelated python38 package failures)

```
[8 built (5 failed), 60 copied (106.8 MiB), 19.1 MiB DL]
error: build of '/nix/store/mkyma3kidvzkkj5wn50ayqp5jiyjj93w-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/71841
3 package failed to build:
python38Packages.spacy python38Packages.textacy python38Packages.thinc

7 package were build:
python27Packages.plac python27Packages.thinc python37Packages.plac python37Packages.spacy python37Packages.textacy python37Packages.thinc python38Packages.plac
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
