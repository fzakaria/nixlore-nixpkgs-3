From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gn: 20181031 -> 20190726
Date: Tue, 30 Jul 2019 02:29:50 +0000
Message-ID: <65524.c516234340@nixpkgs.nixlore.dev>
In-Reply-To: <65524@nixpkgs.nixlore.dev>
References: <65524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65524#issuecomment-516234340
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it did. It appears that they purposely broke backwards compatibility even though they knew it would break chromium: https://gn-review.googlesource.com/c/gn/+/4980

We should probably do what Arch Linux does, and use the commit specified in the Chromium repository. See: https://git.archlinux.org/svntogit/packages.git/tree/trunk/chromium-gn-version.sh?h=packages/gn

I will submit a PR for this in a few minutes.
