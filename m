From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/testing: disallow special chars in machine names in network expressions
Date: Fri, 21 Sep 2018 10:45:07 +0000
Message-ID: <46806.c423491595@nixpkgs.nixlore.dev>
In-Reply-To: <46806@nixpkgs.nixlore.dev>
References: <46806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46806#issuecomment-423491595
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we should do a more thorough validation for Perl variable names while we're at it? Attribute names can be arbitrary Nix strings after all. See https://perldoc.perl.org/perlvar.html.
