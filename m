From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell PS1 formatting issue
Date: Wed, 04 Jan 2017 23:29:34 +0000
Message-ID: <21663.c270518043@nixpkgs.nixlore.dev>
In-Reply-To: <21663@nixpkgs.nixlore.dev>
References: <21663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21663#issuecomment-270518043
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably better suite for the [Nix](https://github.com/NixOS/nix) repo. nix-shell has been rewritten in C so the new file is at [src/nix-build/nix-build.cc line 431](https://github.com/NixOS/nix/blob/9000150a784d05a76455886b1ad8a95e0cff2115/src/nix-build/nix-build.cc#L431).
