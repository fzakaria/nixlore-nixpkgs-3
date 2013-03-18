From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Illumos compatible stdenv-updates
Date: Mon, 18 Mar 2013 20:04:39 +0000
Message-ID: <345.c15078201@nixpkgs.nixlore.dev>
In-Reply-To: <345@nixpkgs.nixlore.dev>
References: <345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345#issuecomment-15078201
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Mar 18, 2013 at 12:45:40PM -0700, Vladimír Čunát wrote:

> Oh, my bad, gmp needs to use bz2 sources, because it's used for bootstraping pure stdenv (on linux). The bootstrapping is very minimalistic, so there's no xz. I corrected it.

Right, I hit that today in the raspberry pi :)

So your letter made me notice I was building stdenv-updates, where I meant
master.
