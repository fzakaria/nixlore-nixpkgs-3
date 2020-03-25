From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: add use-pkgs-prefix option to update script
Date: Wed, 25 Mar 2020 19:34:03 +0000
Message-ID: <83334.c604042760@nixpkgs.nixlore.dev>
In-Reply-To: <83334@nixpkgs.nixlore.dev>
References: <83334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83334#issuecomment-604042760
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have not tested it, but I suppose the following still works?
```
$ ./maintainers/scripts/update-python-libraries --commit --use-pkgs-prefix pkgs/development/python-modules/**/default.nix
```
