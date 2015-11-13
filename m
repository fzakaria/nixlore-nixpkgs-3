From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elisp-ffi: init at git 2014-11-03
Date: Fri, 13 Nov 2015 10:14:29 +0000
Message-ID: <10984.c156387587@nixpkgs.nixlore.dev>
In-Reply-To: <10984@nixpkgs.nixlore.dev>
References: <10984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10984#issuecomment-156387587
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij the `-git` suffix to the name is actually required by nixos contributors guide. And the version must be `YYYY-MM-DD`:

http://nixos.org/nixpkgs/manual/#sec-package-naming:

> If package is fetched from git's commit then the version part of the name must be the date of that (fetched) commit. The date must be in "YYYY-MM-DD" format. Also add "git" to the name - e.g., "pkgname-git-2014-09-23".
