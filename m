From: "chaoflow" <chaoflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env ignores NIX_PATH and -I
Date: Mon, 04 Mar 2013 08:54:37 +0000
Message-ID: <352.c14370283@nixpkgs.nixlore.dev>
In-Reply-To: <352@nixpkgs.nixlore.dev>
References: <352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352#issuecomment-14370283
X-GitHub-Login: chaoflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thx. I solved it now with a symlink in ~/.nix-defexpr

Still confused what cli argument I used. It feels that nixos-rebuild, nix-build and nix-env should accept and listen to the same parameters for the same things.
