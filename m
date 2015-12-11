From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: closure-size: bash-4.3-p42 sha256sum wrong?
Date: Fri, 11 Dec 2015 15:03:20 +0000
Message-ID: <11475.c163958004@nixpkgs.nixlore.dev>
In-Reply-To: <11475@nixpkgs.nixlore.dev>
References: <11475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11475#issuecomment-163958004
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, sorry for the tangent, but other issues (eg #11593) are closed as duplicates of this one. The zalora cache is also not up to date at the moment. ~~I couldn't find a repo with a `nixpkgs-unstable` branch similar to the `nixos-unstable` channel branch last time I looked, and I was told they were similar enough to not be worth worrying about.~~ My point really was just to point out that the delay in getting the bash fixes merged into unstable isn't preserving a good status quo at least for Darwin users, as I know you're not on Darwin and I'm not sure who else is minding the hydra and related merges.

Edit: I see that `nixpkgs-unstable` is now a branch in the channels repository!
