From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luit: fix build on stdenv-updates branch with --disable-selective-werror
Date: Mon, 22 Jul 2013 13:48:00 +0000
Message-ID: <734.c21344889@nixpkgs.nixlore.dev>
In-Reply-To: <734@nixpkgs.nixlore.dev>
References: <734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/734#issuecomment-21344889
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think such modifications are intended to be done in pkgs/servers/x11/xorg/overrides.nix instead of default.nix and generate-expr-from-tarballs.pl.
