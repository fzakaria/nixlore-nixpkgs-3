From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to get $buildPhase from a sub-shell of nix-shell
Date: Sat, 08 Sep 2018 10:42:01 +0000
Message-ID: <43405.c419631531@nixpkgs.nixlore.dev>
In-Reply-To: <43405@nixpkgs.nixlore.dev>
References: <43405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43405#issuecomment-419631531
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a maker for nix that kinda works https://github.com/neomake/neomake/pull/2070 (once in a nix-shell, run `:Neomake! nix`) but sometimes fails like it's missing environment variables :s
