From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: add support for armv7l targets
Date: Sat, 09 Nov 2019 01:27:47 +0000
Message-ID: <72480.r314525438@nixpkgs.nixlore.dev>
In-Reply-To: <72480@nixpkgs.nixlore.dev>
References: <72480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72480#pullrequestreview-314525438
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I wrote a similar patch a while ago to add support for armv7l and armv6l, see: https://github.com/lopsided98/nixpkgs/commit/d6d2c1c893532e93777bdd1d7b7333718e178af9. My patch fixes the target in a few more places that you missed, but I missed the one in build-crate.nix.
