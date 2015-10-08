From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Snabb Switch package
Date: Thu, 08 Oct 2015 10:17:03 +0000
Message-ID: <10272.c146485573@nixpkgs.nixlore.dev>
In-Reply-To: <10272@nixpkgs.nixlore.dev>
References: <10272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10272#issuecomment-146485573
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review gents.

Initially I followed the instructions in [Contributing to nixpkgs](https://nixos.org/wiki/Contributing_to_nixpkgs) but it seems like I should instead follow [Nixpkgs contributors guide](http://nixos.org/nixpkgs/manual/) to get tips like squashing fixup commits, writing commit messages, and choosing package/version names.

Have now:
1. Squashed the fixup commits.
2. Fixed the version name (`snabb-2015.10` vs `snabb-v2015.10`).
3. Added a `longDescription` attribute.
