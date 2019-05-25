From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsMacport crashes on start with new Darwin stdenv
Date: Sat, 25 May 2019 13:12:04 +0000
Message-ID: <61596.c495917475@nixpkgs.nixlore.dev>
In-Reply-To: <61596@nixpkgs.nixlore.dev>
References: <61596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61596#issuecomment-495917475
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm afraid that #61613 doesn't fix the issue. Here's a gist with the new crash, which looks more or less identical to the one I posted above:

https://gist.github.com/dhess/ddb05ea10421743ce757a35336f4929f

I built this with my `nixpkgs` fork here:

https://github.com/dhess/nixpkgs/commit/416ac345a0c3afdad510ae4a6fa87cdc685bbfd1

I'm trying to confirm that this `emacsMacport` has been built with the updated `libdispatch`. I'm having trouble tracking it down. Can you tell me how to figure it out?
