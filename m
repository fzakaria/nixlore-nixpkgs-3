From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.logfire: 4.41.0 -> 5.6.0
Date: Mon, 09 Nov 2026 11:37:20 +0000
Message-ID: <585287.c6739103306@nixpkgs.nixlore.dev>
In-Reply-To: <585287@nixpkgs.nixlore.dev>
References: <585287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585287#issuecomment-6739103306
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261109113720.ltJMMBNnxVnYtE0WSF7wqnM7oj1Ld9_nBsDNKHpej40@z>

> The `garth` failure is a real issue, currently upstream pins Logfire to <5 and there is no tracking issue or pending PR to fix that.

Looking at Garth upstream, it says the library is deprecated and doesn't work any more as Garmin has changed how SSO login works. The right cleanup approach would probably be to remove `garth` from nixpkgs.
