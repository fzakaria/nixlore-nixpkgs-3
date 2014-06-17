From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv no longer builds on darwin due to PR #2798
Date: Tue, 17 Jun 2014 06:42:07 +0000
Message-ID: <2982.c46272376@nixpkgs.nixlore.dev>
In-Reply-To: <2982@nixpkgs.nixlore.dev>
References: <2982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2982#issuecomment-46272376
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this only happens on some machines, as Hydra compiles it fine. I presume it could be caused by `/usr/bin/gcc` being a clang.

IMO, if darwin is to be much used, then using native tools will be very painful. Related #874, CC @shlevy (claimed to maintain darwin these months).
