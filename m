From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] at-spi2-atk, at-spi2-core, clutter-gtk, fribidi: updates, build with meson, adding updareScript
Date: Tue, 05 Jun 2018 17:27:53 +0000
Message-ID: <41365.c394793957@nixpkgs.nixlore.dev>
In-Reply-To: <41365@nixpkgs.nixlore.dev>
References: <41365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41365#issuecomment-394793957
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar Thank you for covering me during rebase 8)

Seems like done.

We talked about building dev documentation in `at-spi2-core`, it fails to build it, I provided `gtk-doc`, it failed to build still with message that said nothing to me, needed manual investigation, so I decided not to get that little thing into my head. Let `at-spi2-core` be without doc gen for now.

`at-spi2-atk`  does not have doc gen.
