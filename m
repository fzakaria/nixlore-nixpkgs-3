From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv: Move devhelp books to outputDevdoc
Date: Fri, 24 Nov 2017 01:06:24 +0000
Message-ID: <31987.c346715981@nixpkgs.nixlore.dev>
In-Reply-To: <31987@nixpkgs.nixlore.dev>
References: <31987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31987#issuecomment-346715981
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, `nix-index` shows that these derivations install devhelp books, currently in `out`: `gnome2.libglademm gnome3.vala libxmlxx libxmlxx3 vala_0_23 vala_0_26 vala_0_28 vala_0_34 vala_0_38`. Please make sure that all of them define `devdoc` output, and update `doc/multiple-output.xml`.
