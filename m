From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terminfo: symlink terminfo to /etc for ncurses
Date: Sat, 01 Jul 2017 09:30:52 +0000
Message-ID: <26897.c312421683@nixpkgs.nixlore.dev>
In-Reply-To: <26897@nixpkgs.nixlore.dev>
References: <26897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26897#issuecomment-312421683
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't https://github.com/NixOS/nixpkgs/issues/19785#issuecomment-312252923 independent of this? My understanding is that it fixes zsh's intended magic handling of the relevant environment variables to Just Work when they're updated live, whereas this PR fixes things that lack such magic.
