From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mounting /nix/store and updating grub results into unbootable system
Date: Wed, 18 May 2016 10:53:52 +0000
Message-ID: <14999.c219992141@nixpkgs.nixlore.dev>
In-Reply-To: <14999@nixpkgs.nixlore.dev>
References: <14999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14999#issuecomment-219992141
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wkennington you're the author of https://github.com/NixOS/nixpkgs/commit/f73f7ccc6e0b17d08d2ef689b76755769d3663b4, could you explain what's going on here? It's quite some edge cases and no comments why they could happen.

Could we just check for `/nix/store` and skip the ro check?
