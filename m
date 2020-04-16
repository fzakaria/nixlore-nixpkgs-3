From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cnijfilter: add 3.80
Date: Thu, 16 Apr 2020 11:03:58 +0000
Message-ID: <65469.c614580987@nixpkgs.nixlore.dev>
In-Reply-To: <65469@nixpkgs.nixlore.dev>
References: <65469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65469#issuecomment-614580987
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated mine as well.

Some of these patches come from a gentoo overlay ebuild:
https://gitlab.com/tokiclover/bar-overlay/-/blob/master/net-print/cnijfilter/cnijfilter-3.80-r2.ebuild

I have only tried to print via Wi-Fi. So IPP via cups I guess.

At the time I remember looking at the PKGBUILD as well, but not sure how it translates to the nix world and as @turion mentioned, I also don't know much about the details of printer drivers and C development.
