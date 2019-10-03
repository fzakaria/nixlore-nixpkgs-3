From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] botan2: 2.7 -> 2.11
Date: Thu, 03 Oct 2019 15:45:31 +0000
Message-ID: <67480.c538003250@nixpkgs.nixlore.dev>
In-Reply-To: <67480@nixpkgs.nixlore.dev>
References: <67480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67480#issuecomment-538003250
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

still seems to be a regression

```
[9 built (1 failed), 0.0 MiB DL]
error: build of '/nix/store/3fzpm8ssl619bvbz1f535j72yz7gzld6-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/67480
1 package failed to build:
neopg

9 package were build:
biboumi botan botan2 kea monotone powerdns reposurgeon softhsm tlspool
```
I might just close  this, neopg hasn't seen an update since april, and it's breaking on some of the botan's deprecation mechanisms
