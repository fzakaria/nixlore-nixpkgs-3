From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkRemovedOptionModule: add replacement argument
Date: Wed, 30 Mar 2016 17:24:33 +0000
Message-ID: <14311.c203539722@nixpkgs.nixlore.dev>
In-Reply-To: <14311@nixpkgs.nixlore.dev>
References: <14311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14311#issuecomment-203539722
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if it's a good idea to use the Nix trace mechanism for presenting large amounts of text, which more properly belong in the manual. I mean, I get annoyed by _single-line_ trace messages, but getting a whole page of text every time I run nixos-rebuild would be very bad... Probably something like `Option foo has been removed; see https://nixos.org/nixos/manual/release-notes.html#sec-release-15.09 for more information` would be better.
