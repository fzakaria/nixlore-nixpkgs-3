From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] speechd: 0.8.5 -> 0.8.8, refactored
Date: Thu, 21 Dec 2017 08:08:46 +0000
Message-ID: <32924.c353285331@nixpkgs.nixlore.dev>
In-Reply-To: <32924@nixpkgs.nixlore.dev>
References: <32924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32924#issuecomment-353285331
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, that was fast. While at it, you can also update espeak https://github.com/NixOS/nixpkgs/compare/master...jtojnar:speechd

I also suspect that the reason default speech synthesizer did not work is `DefaultModule espeak` in `config/speechd.conf`. We will probably want to patch it.
