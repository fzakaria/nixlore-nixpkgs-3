From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: use host derivation to run binary when cross compiling
Date: Wed, 14 Aug 2019 02:10:34 +0000
Message-ID: <66573.c521075335@nixpkgs.nixlore.dev>
In-Reply-To: <66573@nixpkgs.nixlore.dev>
References: <66573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66573#issuecomment-521075335
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks good (I didn't test it), but you might consider refactoring it to use a `zshForBuild` variable, so you don't have to repeat the whole command. See https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/cpython/default.nix#L62 for a similar example.
