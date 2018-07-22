From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghcjsHEAD doesn't build anymore
Date: Sun, 22 Jul 2018 14:49:04 +0000
Message-ID: <33113.c406872056@nixpkgs.nixlore.dev>
In-Reply-To: <33113@nixpkgs.nixlore.dev>
References: <33113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33113#issuecomment-406872056
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build . -A haskell.compiler.ghcjs` builds and there is no attribute called ghcjsHEAD in nixpkgs `master`, so this should probably be closed.
