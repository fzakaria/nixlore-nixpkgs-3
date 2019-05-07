From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.worldengine: fix tests by moving nose to checkInputs
Date: Tue, 07 May 2019 14:16:08 +0000
Message-ID: <60998.r234542746@nixpkgs.nixlore.dev>
In-Reply-To: <60998@nixpkgs.nixlore.dev>
References: <60998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60998#pullrequestreview-234542746
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nix-review pr 60998` [1](https://github.com/Mic92/nix-review)

  2 package were build:
- python27Packages.worldengine
  - python37Packages.worldengine

---
```shell
$ ./results/python37Packages.worldengine/bin/worldengine --version
 -------------------------------------------------------------------
 Federico Tomassetti and Bret Curtis, 2011-2015
 Worldengine - a world generator (v. 0.19.0)
 
 worldengine <world_name> [operation] [options]
 possible operations: world|plates|ancient_map|info|export
 use -h to see options
 -------------------------------------------------------------------
```

Reviewed-by: c0bw3b <c0bw3b@users.noreply.github.com>
