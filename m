From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.stem: 1.7.1 -> 1.8.0
Date: Tue, 07 Jan 2020 17:42:39 +0000
Message-ID: <77224.r339396540@nixpkgs.nixlore.dev>
In-Reply-To: <77224@nixpkgs.nixlore.dev>
References: <77224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77224#pullrequestreview-339396540
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

regression in the nyx and onioncircuits package. Probably from python2Packages.stem failing

```
[5 built (1 failed), 112 copied (508.8 MiB), 137.4 MiB DL]
error: build of '/nix/store/b7f1ydplspxv74fdrbdz55qi6gx053gj-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/77224
3 package failed to build:
nyx onioncircuits python27Packages.stem

4 package built:
prometheus-tor-exporter python37Packages.stem python38Packages.stem qutebrowser
```
