From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Firefox on Darwin
Date: Tue, 31 Jul 2018 12:19:01 +0000
Message-ID: <44186.c409200653@nixpkgs.nixlore.dev>
In-Reply-To: <44186@nixpkgs.nixlore.dev>
References: <44186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44186#issuecomment-409200653
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the no GUI apps thing wasn't really deliberate though. It mostly resulted from the lack of a viable FOSS nib/xib processing toolchain and general lack of good support from the resulting .apps (we've discussed possible strategies for integrating them into `~/Applications` but haven't really done much as a result).

I can't speak for @LnL7, but I definitely welcome (erm, this is awesome) seeing more working GUI apps on Darwin, especially of the flavor that don't require xcode to build 😄
