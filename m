From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bspwm-unstable: init at 2016-09-30
Date: Sat, 08 Oct 2016 05:36:41 +0000
Message-ID: <19347.c252404496@nixpkgs.nixlore.dev>
In-Reply-To: <19347@nixpkgs.nixlore.dev>
References: <19347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19347#issuecomment-252404496
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please note that the package should be include unstable rather than git in the name according to our package naming policy at https://nixos.org/nixpkgs/manual/#sec-package-naming.

> If a package is not a release but a commit from a repository, then the version part of the name must be the date of that (fetched) commit. The date must be in "YYYY-MM-DD" format. Also append "unstable" to the name - e.g., "pkgname-unstable-2014-09-23".
