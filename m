From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] atk: clean up
Date: Mon, 18 Dec 2017 01:53:26 +0000
Message-ID: <32626.r84021380@nixpkgs.nixlore.dev>
In-Reply-To: <32626@nixpkgs.nixlore.dev>
References: <32626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32626#pullrequestreview-84021380
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are all cases of `gobjectIntrospection # For setup hook` for its `_multioutMoveGlibGir` and not for `make_gobject_introspection_find_gir_files`? What do you think about enabling it by default? https://github.com/NixOS/nixpkgs/blob/3366ce99df61132b82e385617c1744dc352a83c2/pkgs/stdenv/generic/default.nix#L45-L60
