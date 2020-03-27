From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.graph-tool: 2.29 -> 2.30
Date: Fri, 27 Mar 2020 00:47:27 +0000
Message-ID: <83342.c604758591@nixpkgs.nixlore.dev>
In-Reply-To: <83342@nixpkgs.nixlore.dev>
References: <83342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83342#issuecomment-604758591
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/bhipple/.cache/nixpkgs-review/pr-83342-1/build.nix
https://github.com/NixOS/nixpkgs/pull/83342
3 package built:
python27Packages.graph-tool python37Packages.graph-tool python38Packages.graph-tool
```

> Built and tested (takes ages, but done).

Yeah no kidding.  I wonder if it still needs `enableParallelBuilding = false;`.  Could be explored as a follow-up.  At any rate, build passes and LGTM, merging.
