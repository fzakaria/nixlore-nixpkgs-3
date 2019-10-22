From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch: 0.29.1 -> 0.29.2
Date: Tue, 22 Oct 2019 16:22:33 +0000
Message-ID: <71677.r305339887@nixpkgs.nixlore.dev>
In-Reply-To: <71677@nixpkgs.nixlore.dev>
References: <71677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71677#pullrequestreview-305339887
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS (1 broken on master)
diff LGTM
executable seems to work

```
[14 built (3 failed), 105 copied (2032.4 MiB), 209.0 MiB DL]
error: build of '/nix/store/8szm4c2zbwpfswrq98zbw2zymm46vg6a-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/71677
1 package failed to build:
python38Packages.alot

13 package were build:
afew alot astroid gmailieer haskellPackages.notmuch muchsync neomutt notmuch notmuch-addrlookup notmuch-mutt python27Packages.notmuch python37Packages.notmuch python38Packages.notmuch
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
