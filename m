From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluespec: init at unstable-2020.02.07
Date: Sat, 08 Feb 2020 21:19:39 +0000
Message-ID: <79468.c583777886@nixpkgs.nixlore.dev>
In-Reply-To: <79468@nixpkgs.nixlore.dev>
References: <79468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79468#issuecomment-583777886
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jcumming thanks for the good vibes, but also a huge thanks to @thoughtpolice and everybody else filing PRs to the upstream repo to get it to build, and to the bluespec people to review and merge these :-)

@thoughtpolice With your remarks addressed (except for the static gmp, which is also the case for our nixpkgs `yices` derivation) - what do you think about merging this?

Having it in the 20.03 release would probably be really nice, and happy to backport bumps and fixes there as well :-)
