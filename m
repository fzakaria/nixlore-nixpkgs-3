From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Generalize some GHCJS stuff for other cross compilers
Date: Sun, 21 Feb 2016 18:03:51 +0000
Message-ID: <13131.c186875271@nixpkgs.nixlore.dev>
In-Reply-To: <13131@nixpkgs.nixlore.dev>
References: <13131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13131#issuecomment-186875271
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 This looks great! Is there any reason not to passthru `bootPkgs` in `pkgs/development/compilers/ghc/nokinds.nix`?
