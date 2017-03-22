From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Machine unbootable with ati_unfree driver
Date: Wed, 22 Mar 2017 20:49:14 +0000
Message-ID: <24210.c288534612@nixpkgs.nixlore.dev>
In-Reply-To: <24210@nixpkgs.nixlore.dev>
References: <24210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24210#issuecomment-288534612
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see a patch for 4.9, which could be required: https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=catalyst

Otherwise we could set a constraint to not allow kernel 4.9.
