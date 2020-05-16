From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wabt: fix patch hash
Date: Sat, 16 May 2020 17:00:20 +0000
Message-ID: <87951.c629676248@nixpkgs.nixlore.dev>
In-Reply-To: <87951@nixpkgs.nixlore.dev>
References: <87951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87951#issuecomment-629676248
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh my mistake, used `nix-prefetch-url` to fetch the hash, forgot `fetchpatch` doesn't use the same hash. Fixed.
