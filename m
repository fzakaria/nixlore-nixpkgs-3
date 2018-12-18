From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] love_11: 11.1 -> 11.2
Date: Tue, 18 Dec 2018 15:49:15 +0000
Message-ID: <52207.c448267141@nixpkgs.nixlore.dev>
In-Reply-To: <52207@nixpkgs.nixlore.dev>
References: <52207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52207#issuecomment-448267141
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-update` uses `nix-prefetch-url` to get the hash for the `src` attribute, so if `fetchFromBitBucket` doesn't work with that, I need to blacklist `fetchFromBitBucket` until I find a better way to get the hash.
