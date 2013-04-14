From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: make pythonPackages self-referential
Date: Sun, 14 Apr 2013 19:09:39 +0000
Message-ID: <463.c16357271@nixpkgs.nixlore.dev>
In-Reply-To: <463@nixpkgs.nixlore.dev>
References: <463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463#issuecomment-16357271
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In haskell-packages.nix, we use the name `self` to refer to the final package set. I would suggest that name for python-packages.nix, too, because it's much shorter than "pythonPackage" while still being quite expressive.
