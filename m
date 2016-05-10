From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages: add pylongecity
Date: Tue, 10 May 2016 15:36:28 +0000
Message-ID: <15358.c218196641@nixpkgs.nixlore.dev>
In-Reply-To: <15358@nixpkgs.nixlore.dev>
References: <15358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15358#issuecomment-218196641
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi @cyrbon thanks for the PR.
Some comments:
- if `doCheck = false;` please add the reason why it is disabled
- typically PyPI is preferred over any other host, but this package is not available via PyPI so it is fine using the GitHub repo
- it's appreciated if you add yourself as maintainer

I see this is a package you are developing yourself and you pushed the first version only yesterday. Perhaps it is a bit early to include the package in Nixpkgs. What do you think? If you need this package yourself, you can put this Nix expression elsewhere and refer to it.
