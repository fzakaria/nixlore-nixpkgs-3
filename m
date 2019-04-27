From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tup: Let tup passthrough NIX_* env vars
Date: Sat, 27 Apr 2019 07:45:09 +0000
Message-ID: <60016.c487264557@nixpkgs.nixlore.dev>
In-Reply-To: <60016@nixpkgs.nixlore.dev>
References: <60016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60016#issuecomment-487264557
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not use `tup generate` in `nix-shell`? `nix-shell` is intended to replicate the behavior of `nix-build`, so one should also follow the same way of working.
