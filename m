From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: extracting package information from PyPI (WIP)
Date: Fri, 22 Apr 2016 21:22:57 +0000
Message-ID: <11587.c213592878@nixpkgs.nixlore.dev>
In-Reply-To: <11587@nixpkgs.nixlore.dev>
References: <11587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11587#issuecomment-213592878
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The url scheme of pypi has changed as @grahamc mentioned on nix-dev. That means with each package update, we need to update the url.

Pre-preduction deployment of the new pypi, warehouse, is now available at https://pypi.org (was https://warehouse.python.org). I just checked and the `simple` API is still there, and it includes sha256 :-)
