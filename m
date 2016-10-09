From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC-8.0.1: Loading temp shared object failed
Date: Sun, 09 Oct 2016 15:15:46 +0000
Message-ID: <18558.c252492259@nixpkgs.nixlore.dev>
In-Reply-To: <18558@nixpkgs.nixlore.dev>
References: <18558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18558#issuecomment-252492259
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've [extended `cabal2nix` to add the necessary flags](https://github.com/NixOS/cabal2nix/commit/87e23de46530382e3c337efbed58c9867bd069f5) in the generated output automatically.
