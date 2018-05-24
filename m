From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package name normalization
Date: Thu, 24 May 2018 10:25:59 +0000
Message-ID: <41007.c391665715@nixpkgs.nixlore.dev>
In-Reply-To: <41007@nixpkgs.nixlore.dev>
References: <41007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41007#issuecomment-391665715
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few guidelines are specified in the nixpkgs manual: https://nixos.org/nixpkgs/manual/#sec-package-naming, e.g.:
> - If a package is not a release but a commit from a repository, then the version part of the name must be the date of that (fetched) commit. The date must be in "YYYY-MM-DD" format. Also append "unstable" to the name - e.g., "pkgname-unstable-2014-09-23".
