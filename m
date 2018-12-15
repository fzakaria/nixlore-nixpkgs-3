From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: add support for the sixaxis controller
Date: Sat, 15 Dec 2018 01:57:21 +0000
Message-ID: <51895.c447527788@nixpkgs.nixlore.dev>
In-Reply-To: <51895@nixpkgs.nixlore.dev>
References: <51895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51895#issuecomment-447527788
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like arch builds them unconditionally, but they are only installed if you install the `bluez-plugins` package:

https://git.archlinux.org/svntogit/packages.git/tree/trunk/PKGBUILD?h=packages/bluez#n148

Thanks for merging this BTW!
