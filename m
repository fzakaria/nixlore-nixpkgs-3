From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] haskell: disable library profiling for static executables
Date: Mon, 20 Aug 2018 22:38:18 +0000
Message-ID: <45406.c414486074@nixpkgs.nixlore.dev>
In-Reply-To: <45406@nixpkgs.nixlore.dev>
References: <45406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45406#issuecomment-414486074
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm `justStaticExecutables` is used in `all-packages.nix` for haskell packages which live in there.  

The attributes in `haskellPackages` are unaffected.
