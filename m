From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xbps: init at 0.52
Date: Fri, 18 May 2018 18:03:36 +0000
Message-ID: <40730.c390286562@nixpkgs.nixlore.dev>
In-Reply-To: <40730@nixpkgs.nixlore.dev>
References: <40730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40730#issuecomment-390286562
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, great.

Unfortunately maybe disabling `-Werror` is needed regardless?

FWIW others seem to do this, but I was inclined to wait until we had problems to do so ourselves...
* https://git.alpinelinux.org/cgit/aports/tree/community/xbps/disable-Werror.patch
* https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=xbps#n24

I have no idea if xbps is "supposed" to work on Darwin at all anyway, hmm...
