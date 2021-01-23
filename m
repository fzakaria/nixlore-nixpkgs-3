From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] iptables: switch from iptables-legacy to iptables-nftables-compat
Date: Sat, 23 Jan 2021 21:49:55 +0000
Message-ID: <81172.c766185065@nixpkgs.nixlore.dev>
In-Reply-To: <81172@nixpkgs.nixlore.dev>
References: <81172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81172#issuecomment-766185065
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The libvirt package, since this PR was opened, updated from being built via autotools to being built via meson, which is causing one of the merge conflicts here.
I wrote an updated patch for libvirt over here: https://github.com/euank/nixpkgs/commit/b23c5c1e02304fc159ac62e910e41be31e4d10fb
Rebasing out the commit here and cherry-picking that over should take care of libvirt correctly.
(Thanks for making / pushing forward this pr btw! It'll be nice to be on a more modern iptables)
