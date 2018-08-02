From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: master: python-rlp build failure
Date: Thu, 02 Aug 2018 20:12:03 +0000
Message-ID: <44373.c410053016@nixpkgs.nixlore.dev>
In-Reply-To: <44373@nixpkgs.nixlore.dev>
References: <44373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44373#issuecomment-410053016
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`rlp` was bumped from 0.6.0 -> 1.0.1 in 3a2734bbad18fca62cec80f1538d91cca2ce935e as part of #43972.
This bump had been tried and reverted before: 367a7ae138b55193d4ddea60940d01f2b10a5cb0
Should we revert again? 
@FRidh @Profpatsch
