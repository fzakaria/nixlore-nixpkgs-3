From: "nyarly" <nyarly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [RFC] nixpkgs/tests: create nixos-independent PoC tests
Date: Wed, 27 Jun 2018 16:26:34 +0000
Message-ID: <36842.c400741027@nixpkgs.nixlore.dev>
In-Reply-To: <36842@nixpkgs.nixlore.dev>
References: <36842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36842#issuecomment-400741027
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To throw in a completely different angle, I found https://github.com/NixOS/nixpkgs/blob/c4fc70f53cfaf673bde7fd009826d62bececa161/pkgs/development/ruby-modules/bundled-common/test.nix incredibly useful. _Maybe_ that's because what I was writing was (too?) complex, but testing the actual Nix functions themselves was extremely quick, a very fast feedback cycle.

There are some (underappreciated, imo) testing utilities in `lib/`, but having something more robust and more widely accepted would be nifty.
