From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrading replaced ghc-with-packages with ghc
Date: Mon, 27 Mar 2017 10:19:55 +0000
Message-ID: <23237.c289413042@nixpkgs.nixlore.dev>
In-Reply-To: <23237@nixpkgs.nixlore.dev>
References: <23237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23237#issuecomment-289413042
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What we *could* do is call the GHC derivation `ghc-with-package-8.0.2` instead. Not sure whether that's ultimately an improvement, but it would prevent this particular surprise from occurring.
