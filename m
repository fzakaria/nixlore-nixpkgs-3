From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustCrate can cause huge closures
Date: Wed, 02 Oct 2019 22:06:52 +0000
Message-ID: <53026.c537702143@nixpkgs.nixlore.dev>
In-Reply-To: <53026@nixpkgs.nixlore.dev>
References: <53026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53026#issuecomment-537702143
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recently discovered https://github.com/kolloch/crate2nix and it filled in some gaps where carnix didn't do it for me. I also noticed the closure sizes are much more manageable. No gcc or rustc, etc.

Might there be a hint in the crate2nix repo on how we can solve this? Or is this another irrelevant item?
