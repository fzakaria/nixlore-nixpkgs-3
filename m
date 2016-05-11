From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Python: autogenerate PyPI source data (2)
Date: Wed, 11 May 2016 11:56:37 +0000
Message-ID: <15007.c218438015@nixpkgs.nixlore.dev>
In-Reply-To: <15007@nixpkgs.nixlore.dev>
References: <15007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15007#issuecomment-218438015
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How hard would it be to convert _all_ of python-packages into a json file ?

If it's possible to take the pypi metadata and convert it into `<package>-<version>.json` files, maybe with a prefix folder to avoid listing limit and dump that into a repo (eg: nixos/python-packages). Then nixpkgs can source that repo for all the metadata and stay lean.

If the python-packages src hash doesn't change and the python packages are pre-built the users wouldn't have to load it either isn't it ?

If that works out okay I think we could do the same for ruby and npm packages as well.
