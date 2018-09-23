From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Updating plan9port
Date: Sun, 23 Sep 2018 20:41:03 +0000
Message-ID: <47067.c423846298@nixpkgs.nixlore.dev>
In-Reply-To: <47067@nixpkgs.nixlore.dev>
References: <47067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47067#issuecomment-423846298
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you post the command that built those .o files with the wrong type (or perhaps the whole build log)? I wonder if it is something along the lines of those being build by plan9port's make command, which autodetects the compiler to be the Ubuntu one, which is perhaps compiling 32/64-bit binaries for your system, which uses a 64/32-bit Nix (wild guess here)
