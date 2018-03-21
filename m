From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Prosody 0.10.0
Date: Wed, 21 Mar 2018 14:46:41 +0000
Message-ID: <32960.c374962919@nixpkgs.nixlore.dev>
In-Reply-To: <32960@nixpkgs.nixlore.dev>
References: <32960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32960#issuecomment-374962919
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a basic test after @fpletz' proposal which starts a server, plays around with the user database via `prosodyctl` and connects locally to send a message using a python xmpp library.

This is the first NixOS test I wrote, I did not find a place where I need to register that test so it gets executed along the other ones, is that right? **EDIT:** I stumbled over a list of many tests inside of `nixpkgs/nixos/release.nix`, but I'm not sure whether I should / need to add it there…

The test could be expanded in some places to cover more which I noted as TODOs, but I'd say the basics sanity checks are covered and this is now good to go, if @globin is fine with how it was written.
