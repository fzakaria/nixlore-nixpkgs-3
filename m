From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: update ipfs to latest 0.4.x
Date: Tue, 05 Jul 2016 16:31:19 +0000
Message-ID: <16705.c230530540@nixpkgs.nixlore.dev>
In-Reply-To: <16705@nixpkgs.nixlore.dev>
References: <16705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16705#issuecomment-230530540
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The last bit would be to create a fetcher for those.

@zimbatm something like replace `curl` with https://github.com/ipfs/ipget in fetchurl?
