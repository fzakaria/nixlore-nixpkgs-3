From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amarok: add last.fm support, bump version
Date: Mon, 08 Jun 2020 21:02:51 +0000
Message-ID: <88016.c640885073@nixpkgs.nixlore.dev>
In-Reply-To: <88016@nixpkgs.nixlore.dev>
References: <88016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88016#issuecomment-640885073
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl Do you want me to rebase on your branch? It looks like your branch subsumes most of what I did in this PR. All that's left is the bumping of Amarok and the addition of `liblastfm` to its `buildInputs`.

Your approach to porting `liblastfm` to Qt5 is different from mine, which just pulls some unreleased commits from the `liblastfm` repo. I'm not sure which is the better strategy. Your fix certainly seems simpler than mine, at least. The patches I'm using seem to be what a few other Linux distros use, though, e.g. Gentoo and Arch.
