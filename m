From: "FireyFly" <FireyFly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Package hexd and pixd
Date: Sun, 12 Nov 2017 22:23:57 +0000
Message-ID: <31567.c343773193@nixpkgs.nixlore.dev>
In-Reply-To: <31567@nixpkgs.nixlore.dev>
References: <31567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31567#issuecomment-343773193
X-GitHub-Login: FireyFly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... oh. Oh dear, that was silly of me. Before deciding to put these packages in nixpkgs I was experimenting with declarative management of user packages, and had put my `hexd` and `pixd` packages inline in my `~/.config/nixpkgs/config.nix` in `packageOverrides`--and apparently promptly forgot about that when I started moving them out to nixpkgs.

Sorry about that. I'm getting the expected hash conflict now with the all-z hash, and getting the expected output after changing to the correct hash. Thanks for helping me debug this :)

---

Also, I've now built the most recent versions (after switching to using the version tags) and they do build and work properly with the most recent force-pushed rebase.
