From: "ivantomac" <ivantomac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: IOTA wallet
Date: Tue, 26 Jan 2021 13:04:48 +0000
Message-ID: <32644.c767528442@nixpkgs.nixlore.dev>
In-Reply-To: <32644@nixpkgs.nixlore.dev>
References: <32644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32644#issuecomment-767528442
X-GitHub-Login: ivantomac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I only just noticed this ticket. I've had the IOTA wallet packaged for a while now and just recently I've also packaged the Trinity wallet, as well as a couple of other crypto wallets such as the NEON wallet and the Avalanche wallet.

I could submit a patch.

They're all missing icons and so just show up with a generic icon, not sure if that's an issue for inclusion in NixOS packages.
The Avalanche wallet is a bit of a hack as it just runs a python http server on a random port and launches a Chromium instance in app mode with a temporary directory for user data and all extensions disabled.
