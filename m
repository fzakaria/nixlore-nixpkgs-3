From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] lvm2: systemd fixes and update
Date: Tue, 02 Jun 2020 09:29:30 +0000
Message-ID: <88565.c637416135@nixpkgs.nixlore.dev>
In-Reply-To: <88565@nixpkgs.nixlore.dev>
References: <88565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88565#issuecomment-637416135
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I dropped `liblvm2cmd`from the expresssion - it's ["a library aiming to simplify typical LV management tasks from a web interface"](https://www.redhat.com/archives/linux-lvm/2008-September/msg00029.html) - see https://github.com/NixOS/nixpkgs/pull/88565/commits/3b7d76bff76f1b0d2312a0528a97ed0615a4dfd7.

If `dmeventd` now depends on it as well, that'll make things more complicated. How do other distros handle this? It seems it's not installed in Gentoo [as well](https://gitweb.gentoo.org/repo/gentoo.git/diff/sys-fs/lvm2/lvm2-2.02.187-r2.ebuild?id=171bc0144212041972ae2e877078cf073b8252a5).
