From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Illumos compatible stdenv-updates
Date: Mon, 18 Mar 2013 19:45:38 +0000
Message-ID: <345.c15077183@nixpkgs.nixlore.dev>
In-Reply-To: <345@nixpkgs.nixlore.dev>
References: <345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345#issuecomment-15077183
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, my bad, gmp needs to use bz2 sources, because it's used for bootstraping pure stdenv (on linux). The bootstrapping is very minimalistic, so there's no xz. I corrected it.
