From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] electrum: 3.2.4 -> 3.3.2 plus new dependencies.
Date: Mon, 21 Jan 2019 15:38:05 +0000
Message-ID: <54417.c456114751@nixpkgs.nixlore.dev>
In-Reply-To: <54417@nixpkgs.nixlore.dev>
References: <54417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54417#issuecomment-456114751
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda 

> Yes, `disabled` is needed.

I have added that.

> Attribute names are the ones in `python-packages.nix`. Package names should adhere to the same name normalization rules (PEP 0503).

Wait, did you just take 3 message to tell me indirectly also via me reading a two-page PEP, that this should be aiohttp-socks instead of aiohttp_socks? I am used to a more welcoming and cooperating approach here on NixOS/nixpkgs. I like to apologize on your behalf for massively wasting my time. I hope that you are having a better day tomorrow.

@Mic92 From my side the review is complete and this is ready to be merged.
