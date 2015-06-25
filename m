From: "maurer" <maurer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add miscellaneous OCaml Packages
Date: Thu, 25 Jun 2015 20:44:04 +0000
Message-ID: <8291.c115391521@nixpkgs.nixlore.dev>
In-Reply-To: <8291@nixpkgs.nixlore.dev>
References: <8291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8291#issuecomment-115391521
X-GitHub-Login: maurer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vgbl I think I addressed all your concerns.
The bitstring 2.0.4 I've got in there passes tests when called from ocamlPackages_4_01 and fails with 4.02, so it seems like turning on tests in the first place would have alerted me to the bug you found.

By the way, are you doing all this checking by hand, or is there a set of linter scripts somewhere to help find these things (e.g. the misinstalled binary, the the typo'd maintainer field)
