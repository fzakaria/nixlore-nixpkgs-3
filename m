From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python37Packages.pip2nix` doesn't work properly
Date: Mon, 30 Dec 2019 16:43:15 +0000
Message-ID: <76563.c569729542@nixpkgs.nixlore.dev>
In-Reply-To: <76563@nixpkgs.nixlore.dev>
References: <76563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76563#issuecomment-569729542
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In pip 18 or 19 or so that module was moved to `_internal`. pip2nix needs to be fixed and updated. Until then that package is broken.
