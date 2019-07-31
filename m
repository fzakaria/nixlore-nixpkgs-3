From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gelasio: init at unstable-2018-08-13
Date: Wed, 31 Jul 2019 16:29:12 +0000
Message-ID: <63273.c516923350@nixpkgs.nixlore.dev>
In-Reply-To: <63273@nixpkgs.nixlore.dev>
References: <63273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63273#issuecomment-516923350
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@colemickens see https://nixos.org/nixpkgs/manual/#sec-package-naming

> If a package is not a release but a commit from a repository, then the version part of the name must be the date of that (fetched) commit. The date must be in "YYYY-MM-DD" format. Also append "unstable" to the name - e.g., "pkgname-unstable-2014-09-23".

It's kinda out of date for `pname` though, so I prepend `unstable` to version.
Checked awhile back and that's fine for nix-env too.
