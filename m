From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.matplotlib: enable tk backend by default
Date: Sun, 02 Dec 2018 09:20:48 +0000
Message-ID: <51344.c443493260@nixpkgs.nixlore.dev>
In-Reply-To: <51344@nixpkgs.nixlore.dev>
References: <51344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51344#issuecomment-443493260
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah that is what I mean. I disabled tk for darwin and as a bonus (side-effect of doing the change in `python-packages.nix` it now also works with the python2 version.

@GrahamcOfBorg build python2.pkgs.matplotlib python3.pkgs.matplotlib
