From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs cannot download xhost-1.0.7.tar.bz2 from any mirror
Date: Sun, 25 Jun 2017 15:42:53 +0000
Message-ID: <26841.c310910058@nixpkgs.nixlore.dev>
In-Reply-To: <26841@nixpkgs.nixlore.dev>
References: <26841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26841#issuecomment-310910058
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I'm able to re-fetch the source on both master and release-17.03.

Maybe transient problem (network or hosting)?

Can you confirm this is still not working for you?

I get the same sha256sum, for what it's worth.
(note the "sha256" field isn't the same as what sha256sum prints, I forget the details but it's Nix-specific)
