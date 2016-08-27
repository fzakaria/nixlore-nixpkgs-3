From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support AMD Radeon RX 480 Polaris
Date: Sat, 27 Aug 2016 15:48:03 +0000
Message-ID: <17991.c242924569@nixpkgs.nixlore.dev>
In-Reply-To: <17991@nixpkgs.nixlore.dev>
References: <17991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17991#issuecomment-242924569
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Mesa builds fine against your updated llvm.

Yes, in fact I'm using the Polaris driver right now.

> We still have a month to stabilize 16.09, so having all in there seems realistic.

I agree, the only big missing piece is LLVM 3.9 and that should come next week.  That would leave enough time for everyone to test the mesa built against the new llvm version.
