From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python37Packages.joblib: import error because setuptools is missing
Date: Thu, 26 Sep 2019 19:27:08 +0000
Message-ID: <69522.c535651453@nixpkgs.nixlore.dev>
In-Reply-To: <69522@nixpkgs.nixlore.dev>
References: <69522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69522#issuecomment-535651453
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a known issue in some python packages that have not been built properly, e.g: 

No, we no longer include setuptools/pkg_resources by default, thus requiring individual packages to declare it as runtime dependancy.
