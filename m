From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CRAN packages have no description
Date: Tue, 21 Sep 2021 08:40:34 +0000
Message-ID: <76999.c923764746@nixpkgs.nixlore.dev>
In-Reply-To: <76999@nixpkgs.nixlore.dev>
References: <76999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76999#issuecomment-923764746
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>The package index that we use to generate the nix expressions unfortunately lack the title field for the packages.

can that be changed?

>These are available in the package tarball (DESCRIPTION) so we could address this by unpacking the tarballs 

i would say use the best method to solve the problem, but it's not an option to not solve it because it takes too much resources
