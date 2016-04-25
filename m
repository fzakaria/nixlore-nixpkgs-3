From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Python: autogenerate PyPI source data
Date: Mon, 25 Apr 2016 12:34:08 +0000
Message-ID: <14927.c214296241@nixpkgs.nixlore.dev>
In-Reply-To: <14927@nixpkgs.nixlore.dev>
References: <14927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14927#issuecomment-214296241
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin actually, having a `fetchPyPI` would solve the url scheme change of PyPI, but you would still need to use say `nix-prefetch-pypi` to obtain the hash and put it in your code. That's something I would like to get rid of. 

(`fetchPyPI` could obtain the hash as I wrote in my previous post, but that would take away most of the use of the hash. A certain Nixpkgs revision wouldn't be unique anymore then either, so let's not do that.)
