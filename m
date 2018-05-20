From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-bindgen: wrap with cc-wrapper to provide location of headers
Date: Sun, 20 May 2018 09:21:07 +0000
Message-ID: <40746.c390468304@nixpkgs.nixlore.dev>
In-Reply-To: <40746@nixpkgs.nixlore.dev>
References: <40746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40746#issuecomment-390468304
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have never tested cross-compilation. For bindgen, I think it would be cool to add a new subcommand to carnix, that would also output the libraries needed (in `default-crate-overrides.nix`) to compile the crate.
