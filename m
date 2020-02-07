From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/testing: add deprecation notice for Perl VM tests
Date: Fri, 07 Feb 2020 22:59:34 +0000
Message-ID: <79335.c583652320@nixpkgs.nixlore.dev>
In-Reply-To: <79335@nixpkgs.nixlore.dev>
References: <79335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79335#issuecomment-583652320
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While in principle being in favour of this, I have a question about your refactoring plans: Will the current Python driver API (both Nix and Python) stay compatible? If we advocate to move away from the Perl test infra, we should have something ready that will still be compatible for at least the next release in half a year.

If there a big changes planned, keeping the Perl stuff around could be worthwhile and a manageable technical debt because both test drivers could be cleanly separated with the Perl driver in maintenance mode.

If the Python API is considered stable, awesome! :+1:
