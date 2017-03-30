From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: Bump to 2.02-rc2
Date: Thu, 30 Mar 2017 10:34:19 +0000
Message-ID: <24451.c290371607@nixpkgs.nixlore.dev>
In-Reply-To: <24451@nixpkgs.nixlore.dev>
References: <24451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24451#issuecomment-290371607
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did see that unifont code affecting the configure script (in https://github.com/NixOS/nixpkgs/pull/22923). I'm guessing that it still works for most text without unifont but you don't see Unicode characters without it.

As a data point, Arch Linux also does the unifont dance: https://git.archlinux.org/svntogit/packages.git/tree/trunk/PKGBUILD?h=packages/grub
