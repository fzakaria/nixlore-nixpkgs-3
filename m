From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfst: 1.7.2 -> 1.7.4
Date: Sat, 02 Nov 2019 21:50:50 +0000
Message-ID: <72599.c549084380@nixpkgs.nixlore.dev>
In-Reply-To: <72599@nixpkgs.nixlore.dev>
References: <72599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72599#issuecomment-549084380
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From [`NEWS`](http://www.openfst.org/twiki/pub/FST/FstDownload/NEWS) :

>    * Removes harmful constexpr specifications in FAR (1.7.4)
>    * Improved script API support for EncodeMapper (1.7.4)
>    * New header format for the EncodeMapper (1.7.4)
>    * Imrproved C++17 compatibility shims (1.7.4)
>    * Rewrite of the compactor interface (1.7.4)
>    * Overloads Arc constructors with default weight argument (1.7.3)
>    * Fixes RmEpsilon and Union property checking bugs (1.7.3)
>    * Makes Isomorphic more robust to nondeterminism (1.7.3)
>    * Adds default weight argument to SetFinal (1.7.3)
>    * Cleans up low-level logging (1.7.3)
>    * Adds power-weight mappers (1.7.3)
>    * Adds expander cache (1.7.3)

Nothing asking for a backport
