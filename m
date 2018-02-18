From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radare2: 2.2.0 -> 2.3.0
Date: Sun, 18 Feb 2018 21:32:11 +0000
Message-ID: <35146.c366549614@nixpkgs.nixlore.dev>
In-Reply-To: <35146@nixpkgs.nixlore.dev>
References: <35146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35146#issuecomment-366549614
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64 failure is the "/bin/sh" problem, lack of arith expr support.  Don't know if it worked previously, but at least this particular failure should be resolved by fixing/updating that.

(cc https://github.com/nix-community/aarch64-build-box/issues/17)
