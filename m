From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nettle: 3.4.1 -> 3.5.1
Date: Wed, 02 Oct 2019 17:42:30 +0000
Message-ID: <68593.r296410928@nixpkgs.nixlore.dev>
In-Reply-To: <68593@nixpkgs.nixlore.dev>
References: <68593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68593#pullrequestreview-296410928
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`unbound` build is broken by this, which results into a mass breakage (through a DANE library in gnutls).  We'll need to resolve that before merging.
