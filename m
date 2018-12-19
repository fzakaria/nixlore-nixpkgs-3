From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libwacom udev rules missing
Date: Wed, 19 Dec 2018 09:07:50 +0000
Message-ID: <52490.c448521554@nixpkgs.nixlore.dev>
In-Reply-To: <52490@nixpkgs.nixlore.dev>
References: <52490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52490#issuecomment-448521554
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently it needs to be generated manually in `postInstall`: https://git.archlinux.org/svntogit/packages.git/tree/trunk/PKGBUILD?h=packages/libwacom

And there might be some issue with cross-compilation, better do what glib does: https://github.com/NixOS/nixpkgs/pull/51824
