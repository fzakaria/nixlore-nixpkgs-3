From: "MrSorcus" <MrSorcus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to get sha256sum (or any other) of source archive?
Date: Sun, 19 Nov 2017 22:40:49 +0000
Message-ID: <31823.c345556243@nixpkgs.nixlore.dev>
In-Reply-To: <31823@nixpkgs.nixlore.dev>
References: <31823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31823#issuecomment-345556243
X-GitHub-Login: MrSorcus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-prefetch-url --type sha256 --unpack https://github.com/path/to/archive.tar.gz` works fine.
Thanks you so much.
