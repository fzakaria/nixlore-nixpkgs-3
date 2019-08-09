From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subversionClient: 1.12.0 -> 1.12.2
Date: Fri, 09 Aug 2019 02:26:53 +0000
Message-ID: <66169.r272919959@nixpkgs.nixlore.dev>
In-Reply-To: <66169@nixpkgs.nixlore.dev>
References: <66169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66169#pullrequestreview-272919959
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS
diff LGTM
binaries seem to work

```
[29 built, 529 copied (1644.4 MiB), 639.7 MiB DL]
https://github.com/NixOS/nixpkgs/pull/66169
2 package are marked as broken and were skipped:
chronos reposurgeon

25 package were build:
cabal2nix dep2nix gitFull gitSVN gitAndTools.svn-all-fast-export svn2git hydra marathon mesos muse nix-prefetch-scripts nix-prefetch-svn nix-update-source perl528Packages.SVNSimple perl530Packages.SVNSimple python27Packages.pysvn rabbitvcs rapidsvn spark subversion subversionClient svnfs urjtag vcstool ydiff
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
