From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin: 0.15.0.1 -> 0.15.1
Date: Tue, 14 Nov 2017 16:27:00 +0000
Message-ID: <31625.c344314223@nixpkgs.nixlore.dev>
In-Reply-To: <31625@nixpkgs.nixlore.dev>
References: <31625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31625#issuecomment-344314223
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be in `bsdmainutils` (not in nixpkgs, Debian this for instance), that should also be provided in Darwin by default.

Homebrew doesn't have a special dependendy: https://github.com/Homebrew/homebrew-core/blob/f1a3fd6bd5263d69155a6518b7dcfc50c38af913/Formula/bitcoin.rb

Not sure which derivation that would bein nixpkgs, though.
