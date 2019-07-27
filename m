From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing LibLUV dependency for most recent neovim versions
Date: Sat, 27 Jul 2019 21:18:42 +0000
Message-ID: <64400.c515714276@nixpkgs.nixlore.dev>
In-Reply-To: <64400@nixpkgs.nixlore.dev>
References: <64400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64400#issuecomment-515714276
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have it working here: https://github.com/gloaming/nixpkgs/commit/930254677c19e628ec2ab0033758cf67e0944925

To do it more nicely, we would need `luv` to provide a unified build configuration that produces all outputs and a single `pkgconfig` (and rockspec, I assume). 

Preferably, we should also get the Neovim build to accept a dynamic library.
