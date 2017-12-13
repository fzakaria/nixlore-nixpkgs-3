From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build working standalone executables using racket
Date: Wed, 13 Dec 2017 19:16:46 +0000
Message-ID: <11698.c351493190@nixpkgs.nixlore.dev>
In-Reply-To: <11698@nixpkgs.nixlore.dev>
References: <11698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11698#issuecomment-351493190
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, disregard that, while executables produced this way do not run out of the box, I'm not sure how this can be accomplished in NixOS any other way. If Racket were to be patched to point to specific `/nix/store` paths, paths would go stale unless executable is inside Nix store.
