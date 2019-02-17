From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Collision between system-essential packages
Date: Sun, 17 Feb 2019 08:33:02 +0000
Message-ID: <55886.c464428935@nixpkgs.nixlore.dev>
In-Reply-To: <55886@nixpkgs.nixlore.dev>
References: <55886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55886#issuecomment-464428935
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For coreutils, ArchLinux seems to leave out the kill binary: https://git.archlinux.org/svntogit/packages.git/tree/trunk/PKGBUILD?h=packages/coreutils#n39

This also feels a bit wrong, as it isn't the original package anymore. Changing the priority does indeed sound like a better option. Coreutils should have a lower priority.
