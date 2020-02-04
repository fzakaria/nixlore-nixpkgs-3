From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] firefoxPackages.tor-browser: 8.5.6 -> 9.0.4
Date: Tue, 04 Feb 2020 22:20:29 +0000
Message-ID: <77507.c582144134@nixpkgs.nixlore.dev>
In-Reply-To: <77507@nixpkgs.nixlore.dev>
References: <77507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77507#issuecomment-582144134
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The code needed to support those versions is tiny compared to the space that would be needed to keep two separate almost full-system closures (firefox is the largest package on my system) when you need to install them, so using an older nixpkgs is not a good option, IMHO.

Disk space still is much cheaper compared to the the additional time maintainers have when having to think about and verify all the various permutations

I heard multiple complaints about how complicated things currently are, and really don't see disk consumption a valid argument, sorry.
