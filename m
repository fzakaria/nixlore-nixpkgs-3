From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] added hwinfo
Date: Mon, 20 Apr 2015 15:02:11 +0000
Message-ID: <7479.c94476537@nixpkgs.nixlore.dev>
In-Reply-To: <7479@nixpkgs.nixlore.dev>
References: <7479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7479#issuecomment-94476537
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, for some strange reason it looks like gentoo and arch at least are using the rpm's.  You can easily switch fetchurl to use the tarball from the release though. (e.g. https://github.com/openSUSE/hwinfo/archive/21.12.tar.gz)  It just makes it a bit cleaner not having to use rpmextract and then you won't need the `unpackPhase` either.
