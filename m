From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsclient does not work in Nix shells due to changed TMPDIR
Date: Fri, 05 Jun 2020 11:37:54 +0000
Message-ID: <55201.c639428382@nixpkgs.nixlore.dev>
In-Reply-To: <55201@nixpkgs.nixlore.dev>
References: <55201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55201#issuecomment-639428382
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This annoyed me too when I first ran into it, though now I'm actually taking advantage of it to run separate emacs inside and outside of an FHS chroot via nix-shell. I could of course explicitly set environment variables for that use case. Making them consistent by default would certainly be less confusing.
