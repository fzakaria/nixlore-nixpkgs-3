From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sambaMaster: 4.8.0_2018-01-25 -> 2018-03-09
Date: Mon, 12 Mar 2018 21:18:15 +0000
Message-ID: <36874.c372465853@nixpkgs.nixlore.dev>
In-Reply-To: <36874@nixpkgs.nixlore.dev>
References: <36874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36874#issuecomment-372465853
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This version scheme is currently broken and won't work with `nix-env`.

See https://nixos.org/nixpkgs/manual/#sec-package-naming:

> If a package is not a release but a commit from a repository, then the version part of the name must be the date of that (fetched) commit. The date must be in "YYYY-MM-DD" format. Also append "unstable" to the name - e.g., "pkgname-unstable-2014-09-23".
