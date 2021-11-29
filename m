From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrade to Ceph 13
Date: Mon, 29 Nov 2021 04:22:00 +0000
Message-ID: <42830.c981280527@nixpkgs.nixlore.dev>
In-Reply-To: <42830@nixpkgs.nixlore.dev>
References: <42830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42830#issuecomment-981280527
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to https://github.com/NixOS/nixpkgs/issues/42830#issuecomment-435684031

> I've also taken a quick look at current Gentoo and Arch, both disable the dashboard for this reason.

Arch now has the dashboard enabled:

https://github.com/archlinux/svntogit-community/blob/7d175f33f27b21e2ecc17877bbf21822d8f621de/trunk/PKGBUILD#L185

but interestingly it [uses `-DWITH_SYSTEM_NPM=OFF`](https://github.com/archlinux/svntogit-community/blob/7d175f33f27b21e2ecc17877bbf21822d8f621de/trunk/PKGBUILD#L196).
