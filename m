From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: standardize multi-versioning suffix pattern in all-packages.nix
Date: Fri, 26 Aug 2016 14:26:51 +0000
Message-ID: <17625.c242750360@nixpkgs.nixlore.dev>
In-Reply-To: <17625@nixpkgs.nixlore.dev>
References: <17625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17625#issuecomment-242750360
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm in favor of `package_V_V`. Note that in a few rare cases the package name includes part of the version, as in `python3`. Not sure if we should use `python3_3` or `python_3_3` (probably the former to be consistent with the `python3` attribute).
