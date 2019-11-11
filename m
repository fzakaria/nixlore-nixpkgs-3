From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] circus: fix incompatible dependency of python-circus
Date: Mon, 11 Nov 2019 09:37:58 +0000
Message-ID: <73199.c552366076@nixpkgs.nixlore.dev>
In-Reply-To: <73199@nixpkgs.nixlore.dev>
References: <73199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73199#issuecomment-552366076
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it is used *only* as an application, then it could be moved out of `python-packages.nix` and `python-modules/` and use `tornado_4`.
