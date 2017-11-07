From: "maximedenes" <maximedenes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "coqPackages.{ssreflect,mathcomp}: 1.6.1 -> 1.6.4"
Date: Tue, 07 Nov 2017 17:41:20 +0000
Message-ID: <31368.c342562763@nixpkgs.nixlore.dev>
In-Reply-To: <31368@nixpkgs.nixlore.dev>
References: <31368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31368#issuecomment-342562763
X-GitHub-Login: maximedenes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl @Zimmi48 What do you think would be the right approach?

I would suggest to remove the ad-hoc `coqPackages_8_4` (the next versions are more generic and better factorized). Coq 8.4 has been unsupported for nearly two years.

In a second step, I can try to convert the OPAM packages found in the Coq Package Index to Nix in a more systematic way.

Of course, I'm fine with any other approach, but it would be good to make sure it is going to scale and lead to some stability.
