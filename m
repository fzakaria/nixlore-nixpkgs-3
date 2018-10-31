From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cyrus-sasl fails to build on musl
Date: Wed, 31 Oct 2018 13:00:17 +0000
Message-ID: <47105.c434677302@nixpkgs.nixlore.dev>
In-Reply-To: <47105@nixpkgs.nixlore.dev>
References: <47105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47105#issuecomment-434677302
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed building under musl. It seemed to build 3 copies of perl, 2 copies of binutils and a couple of distinct versions of db along the way, but I did get it to build `pkgsMusl.cyrus_sasl` from `c3b2c31b2f18c4cf4cae64c090e06fab24fe6b3e`. I've switched approaches so don't really need the musl stuff right now, but I do appreciate your diligence fixing this.
