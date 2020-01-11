From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnustep.base fails with undefined symbol: xmemdup
Date: Sat, 11 Jan 2020 21:10:43 +0000
Message-ID: <76927.c573354739@nixpkgs.nixlore.dev>
In-Reply-To: <76927@nixpkgs.nixlore.dev>
References: <76927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76927#issuecomment-573354739
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah this broke with the gcc9 update. It uses clang but that's not the main problem, eg. `gnustep-make` which also uses the clangStdenv works fine.

@vcunat Yeah, my question was why should unar block the channel.
