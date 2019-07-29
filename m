From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitaly: fix hashes
Date: Mon, 29 Jul 2019 13:02:54 +0000
Message-ID: <65468.c515982126@nixpkgs.nixlore.dev>
In-Reply-To: <65468@nixpkgs.nixlore.dev>
References: <65468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65468#issuecomment-515982126
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd be interested to know how to reproduce or even what's in the store paths with the faulty hashes.
I have noticed cases where `nix-prefetch-git` will return an empty path and `vgo2nix` takes that into account but I don't know what I can reasonably do except reimplement `nix-prefetch-git`.
