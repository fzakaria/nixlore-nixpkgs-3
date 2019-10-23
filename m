From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.magic-wormhole-mailbox-server: 0.3.1 -> 0.4.1
Date: Wed, 23 Oct 2019 16:26:17 +0000
Message-ID: <71784.r306024526@nixpkgs.nixlore.dev>
In-Reply-To: <71784@nixpkgs.nixlore.dev>
References: <71784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71784#pullrequestreview-306024526
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like this also cuts support for python2, should probably update

```
[4 built (5 failed), 0.0 MiB DL]
error: build of '/nix/store/jsh3a79lka7jn1fbzl4bgpl3dc4gfqs1-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/71784
1 package are marked as broken and were skipped:
tahoe-lafs

4 package failed to build:
python27Packages.magic-wormhole python27Packages.magic-wormhole-mailbox-server python38Packages.magic-wormhole python38Packages.magic-wormhole-mailbox-server

3 package were build:
gnome-keysign magic-wormhole python37Packages.magic-wormhole-mailbox-server
```
