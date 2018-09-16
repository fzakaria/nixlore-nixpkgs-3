From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: skip flaky os/exec TestExtraFiles
Date: Sun, 16 Sep 2018 09:01:58 +0000
Message-ID: <46706.c421727644@nixpkgs.nixlore.dev>
In-Reply-To: <46706@nixpkgs.nixlore.dev>
References: <46706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46706#issuecomment-421727644
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46706&attempt_id=dad4867b-d8b8-4ee6-8878-feb61870b9ea)

The following builds were skipped because they don't evaluate on x86_64-darwin: pkgsi686Linux.go_1_11

Partial log (click to expand)
```
Cannot nix-instantiate `pkgsi686Linux.go_1_11' because:
error: assertion failed at /private/var/lib/ofborg/builds/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-ndnd/pkgs/top-level/stage.nix:150:21

```
