From: "taktoa" <taktoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] `NIX_PATH`-free `nixpkgs`
Date: Sat, 14 Oct 2017 07:13:24 +0000
Message-ID: <30399.c336616220@nixpkgs.nixlore.dev>
In-Reply-To: <30399@nixpkgs.nixlore.dev>
References: <30399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30399#issuecomment-336616220
X-GitHub-Login: taktoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vaibhavsagar Pretty much all of this rigmarole is because we want the semantics of `fetchTarball` but we want it to cache properly. Once Nix 1.12 is released, `fetchTarball` will have a `sha256` option, and most of this code will be obviated as a result.
