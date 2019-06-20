From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Archive fetched by fetchFromGitHub is unpacked regardless of hash check
Date: Thu, 20 Jun 2019 13:22:42 +0000
Message-ID: <63564.c504023767@nixpkgs.nixlore.dev>
In-Reply-To: <63564@nixpkgs.nixlore.dev>
References: <63564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63564#issuecomment-504023767
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are also uses of `fetchFromGitHub` outside Nixpkgs, which should be considered. In principle there is no reason for `fetchFromGitHub`, one can use `fetchurl` or `fetchgit` just fine. 

Closing because there isn't really anything to do.
