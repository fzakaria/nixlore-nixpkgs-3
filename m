From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Evaluation error in searx
Date: Mon, 07 Aug 2017 23:55:02 +0000
Message-ID: <28015.c320811706@nixpkgs.nixlore.dev>
In-Reply-To: <28015@nixpkgs.nixlore.dev>
References: <28015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28015#issuecomment-320811706
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lots of python packages that aren't modules like services or tools have already been moved out of `python-packages.nix`. Those derivations don't have this problem even though their code is similar to seax.

@FRidh Do you have an idea?
