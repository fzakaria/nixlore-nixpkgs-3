From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "firefox-esr: 52.5.0esr -> 52.5.1esr"
Date: Fri, 08 Dec 2017 00:31:38 +0000
Message-ID: <32418.c350136926@nixpkgs.nixlore.dev>
In-Reply-To: <32418@nixpkgs.nixlore.dev>
References: <32418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32418#issuecomment-350136926
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the last year

* I had missing sources twice (but I'm too lazy to check all the revisions now)

* bugs that made it unusable twice (I only cared about the first one, but still):
  918f33110425c1a82234b8718ea22753b932d6f6 (previous update disabled alsa)
  and e067d26f43c2b798db692e329afc074b79acf086 (some of the previous updates broke i686)

* I had it to surprisingly start failing to build with some of packages
  overriden at least once (there's almost no way I can find that now, my
  configs and nixpkgs are separate repositories and there're just too
  many possible combinations).

I will start properly documenting all the failures from now on.
