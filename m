From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: any example of compiling python3 in NixOS?
Date: Wed, 23 Oct 2019 11:27:07 +0000
Message-ID: <71801.c545398375@nixpkgs.nixlore.dev>
In-Reply-To: <71801@nixpkgs.nixlore.dev>
References: <71801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71801#issuecomment-545398375
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then just follow the cython examples on how to create a `setup.py` Python package. There isn't anything different here with Nix, aside from using `buildPythonPackage` that than packages and builds your Python package.
