From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adding new package: pyre-check (untested)
Date: Sun, 20 May 2018 16:04:26 +0000
Message-ID: <40809.c390492643@nixpkgs.nixlore.dev>
In-Reply-To: <40809@nixpkgs.nixlore.dev>
References: <40809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40809#issuecomment-390492643
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You'll have to add a `callPackage` invocation to this in `pkgs/top-level/all-packages.nix`.  Then you should be able to build it by cd'ing to the src tree and running:

```
[~/src/nixpkgs] $ nix-build -A pyre-check
```
