From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nox is broken
Date: Thu, 03 Aug 2017 04:31:49 +0000
Message-ID: <26392.c319865073@nixpkgs.nixlore.dev>
In-Reply-To: <26392@nixpkgs.nixlore.dev>
References: <26392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26392#issuecomment-319865073
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, never mind; user error on my part. Sorry for the noise.

If you're curious, I should have run `NIX_PATH=nixpkgs=$HOME/src/nixpkgs nix-shell  -p nox --run zsh`. The nix UI could really use some improvement.
