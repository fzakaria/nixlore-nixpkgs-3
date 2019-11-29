From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.zodbpickle: 1.0.4 -> 2.0.0
Date: Fri, 29 Nov 2019 20:56:03 +0000
Message-ID: <74607.r324852798@nixpkgs.nixlore.dev>
In-Reply-To: <74607@nixpkgs.nixlore.dev>
References: <74607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74607#pullrequestreview-324852798
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

zod failure specific to python3.8
```
[6 built (1 failed), 58 copied (69.1 MiB), 14.8 MiB DL]
error: build of '/nix/store/965kc3c21x7pmwzrn0j9h8bxwr2wggl4-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/74607
1 package failed to build:
python38Packages.zodb

5 package were built:
python27Packages.zodbpickle python37Packages.zodb python37Packages.zodbpickle python38Packages.zodbpickle vulnix
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
