From: "3noch" <3noch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] callCabal2nix: Don't rebuild unchanged cabal file
Date: Tue, 14 Mar 2017 03:43:26 +0000
Message-ID: <23880.c286313617@nixpkgs.nixlore.dev>
In-Reply-To: <23880@nixpkgs.nixlore.dev>
References: <23880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23880#issuecomment-286313617
X-GitHub-Login: 3noch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ignorantly wonder if this will have issues when a build requires that you copy a closure to a remote machine. I doubt it, but it's an edge case to consider.
