From: "Havvy" <Havvy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodejs-argon: init at 2.4.1, nodejs-4_1: renamed to nodejs-stable
Date: Mon, 16 Nov 2015 09:55:17 +0000
Message-ID: <11043.c156974833@nixpkgs.nixlore.dev>
In-Reply-To: <11043@nixpkgs.nixlore.dev>
References: <11043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11043#issuecomment-156974833
X-GitHub-Login: Havvy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couldn't build locally because the `openssl = openssl_2_0_1;` got removed at some point. Also removed `v8` as an argument to `argon.nix` since we let Node.js use its own version of v8 which has its own backported patches. Should also be removed from nodejs-stable, but I'll do that when I update it to v5.0.0.

Can build locally now with both node-stable and node-argon. \o/
