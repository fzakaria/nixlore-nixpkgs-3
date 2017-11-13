From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] braincurses: init at 1.1.0
Date: Mon, 13 Nov 2017 21:47:44 +0000
Message-ID: <31562.c344069668@nixpkgs.nixlore.dev>
In-Reply-To: <31562@nixpkgs.nixlore.dev>
References: <31562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31562#issuecomment-344069668
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda Try to build it with `nix-build -E "with import <nixpkgs> {}; callPackage ./. { stdenv = clangStdenv; }"`. If it does, there's a good chance it will build on Darwin.
