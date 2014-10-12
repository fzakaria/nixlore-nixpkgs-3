From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Generalize GHC to haskellCompiler in the Haskell infrastrucutre of Nix.
Date: Sun, 12 Oct 2014 13:59:22 +0000
Message-ID: <4476.c58800037@nixpkgs.nixlore.dev>
In-Reply-To: <4476@nixpkgs.nixlore.dev>
References: <4476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4476#issuecomment-58800037
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am rather uncomfortable about the notion of merging such extensive changes into the existing code base  without having seen any concrete use case whatsoever. Everything would be much easier if you could provide some minimally intrusive patch that actually does something, i.e. that actually builds a single package with ghcjs or haste.
