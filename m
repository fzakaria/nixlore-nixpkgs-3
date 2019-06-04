From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update packet python
Date: Tue, 04 Jun 2019 01:58:10 +0000
Message-ID: <62265.c498489485@nixpkgs.nixlore.dev>
In-Reply-To: <62265@nixpkgs.nixlore.dev>
References: <62265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62265#issuecomment-498489485
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should have been in the https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md but  the explanation is not good, I will try to update it. Meanwhile you can grep the repostiory log and you will see pythonPackages.XXX at the start.
If it works with both python 2 and 3, use `pythonPackages` else `python3Packages`. Both are an alias to python.pkgs so I suppose they are here to provide some abstraction over the underlying implementation.
