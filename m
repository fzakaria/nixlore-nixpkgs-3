From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to get sha256sum (or any other) of source archive?
Date: Sun, 19 Nov 2017 13:31:59 +0000
Message-ID: <31823.c345517176@nixpkgs.nixlore.dev>
In-Reply-To: <31823@nixpkgs.nixlore.dev>
References: <31823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31823#issuecomment-345517176
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Either nix-hash for files outside of nix store or `nix-prefetch-url '<nixpkgs>' -A hello.src` for nixpkgs attributes or `nix-prefetch-url "http://example.com/file"` for urls.
