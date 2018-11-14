From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Shake library not installed with GHC
Date: Wed, 14 Nov 2018 22:23:38 +0000
Message-ID: <50335.c438841563@nixpkgs.nixlore.dev>
In-Reply-To: <50335@nixpkgs.nixlore.dev>
References: <50335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50335#issuecomment-438841563
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is expected behaviour, unlike other package managers "installing" libraries intentionally does not work. See https://nixos.wiki/wiki/FAQ/Libraries and https://nixos.org/nixpkgs/manual/#how-to-install-a-compiler-with-libraries for more details.
