From: "FireyFly" <FireyFly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Package hexd and pixd
Date: Sun, 12 Nov 2017 21:54:55 +0000
Message-ID: <31567.c343771219@nixpkgs.nixlore.dev>
In-Reply-To: <31567@nixpkgs.nixlore.dev>
References: <31567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31567#issuecomment-343771219
X-GitHub-Login: FireyFly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej Hmm, `nix-prefetch-url` does appear to download and print the hash.. however, changing the hash to a dummy value (all 'z', i.e. `sha256 = "zzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzz"`) seems to still just print the cached build's store path. I'm expecting a hash mismatch error in that case, surely?
