From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: standardize multi-versioning suffix pattern in all-packages.nix
Date: Wed, 10 Aug 2016 08:45:47 +0000
Message-ID: <17625.c238803596@nixpkgs.nixlore.dev>
In-Reply-To: <17625@nixpkgs.nixlore.dev>
References: <17625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17625#issuecomment-238803596
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In certain cases we have multiple versions because we want to support all those versions (e.g. Python interpreters) whereas in other cases we just need that version for a single or a couple of other packages. I've noticed that in `python-packages.nix` the format `package_V_V` is mostly used. 

My preference is `packageVV` because it is shortest. If it is not in the guidelines I suggest adding this.
