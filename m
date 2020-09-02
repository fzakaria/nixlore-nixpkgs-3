From: "golddranks" <golddranks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Wed, 02 Sep 2020 23:27:30 +0000
Message-ID: <63720.c686091042@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-686091042
X-GitHub-Login: golddranks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have an impression that NCG is a GHC backend that produces machine code directly (as opposed to the other backends that produce C or LLVM IR). If the NCG doesn't support compiling to AArch64, I don't see how the build is supposed to work even when NOT cross-compiling. Are backends allowed to be switched when cross-compiling or not? (Are cross-compiled packages even expected to be the same as the natively built ones?)
