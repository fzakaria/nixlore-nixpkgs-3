From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: build with cryptsetup support, add cryptsetup generators
Date: Mon, 25 May 2020 02:24:29 +0000
Message-ID: <66856.c633344857@nixpkgs.nixlore.dev>
In-Reply-To: <66856@nixpkgs.nixlore.dev>
References: <66856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66856#issuecomment-633344857
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased it, will push after some testing and so on.

> Can you also extend the installer tests with something making use of the lvm generators, probing for `lvm2-activation-*.service` units actually generated, and executed successfully?

I'll see what I can do.

Sidenote: I just found out that the upstream lvm2 repository actually contains [a nix file](https://github.com/lvmteam/lvm2/blob/master/nix/default.nix) for running tests. That hasn't been touched in years, though.
