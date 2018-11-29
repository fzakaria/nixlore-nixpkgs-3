From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add mill build tool
Date: Thu, 29 Nov 2018 19:31:21 +0000
Message-ID: <51110.r179974905@nixpkgs.nixlore.dev>
In-Reply-To: <51110@nixpkgs.nixlore.dev>
References: <51110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51110#pullrequestreview-179974905
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Okay. I see that it does look for javac to compile java. It seems to work fine for interactive use as is. It probably will need some more work to be used inside a Nix build (e.g. some artefacts need to be fetched, probably can be done in a way similar to what's done in `bloop`).

I think this is good to be merged.
Just in case, cc'ing `sbt` maintainers @nequissimus @rickynils

Reviewed-by: veprbl <veprbl@users.noreply.github.com>
