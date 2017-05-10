From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] souper: 2017-03-07 -> 2017.03.23
Date: Wed, 10 May 2017 20:52:06 +0000
Message-ID: <25683.c300608785@nixpkgs.nixlore.dev>
In-Reply-To: <25683@nixpkgs.nixlore.dev>
References: <25683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25683#issuecomment-300608785
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darn, sorry I couldn't find that document.  Knew it existing somewhere.

Will drop the version change portion.

The "more nix-env friendly" claim seems to be at least partially untrue: apparently it's the shell completion that doesn't work nicely with the hyphenated dates as version strings.  I have no evidence nix-env itself handles dots and differently than hyphens, my mistake.
