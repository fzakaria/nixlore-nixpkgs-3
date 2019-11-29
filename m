From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.traits: 5.1.2 -> 5.2.0
Date: Fri, 29 Nov 2019 20:28:39 +0000
Message-ID: <74618.r324848711@nixpkgs.nixlore.dev>
In-Reply-To: <74618@nixpkgs.nixlore.dev>
References: <74618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74618#pullrequestreview-324848711
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

nipype broken on master
```
[4 built (2 failed), 117 copied (430.6 MiB), 61.2 MiB DL]
error: build of '/nix/store/by7w4lkc8p6ppimvp4wwrnc6w3p5whns-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/74618
2 package failed to build:
python27Packages.nipype python37Packages.nipype

3 package were built:
python27Packages.traits python37Packages.traits python38Packages.traits
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
