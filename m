From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use nix-env from a user account
Date: Fri, 30 Mar 2018 13:47:30 +0000
Message-ID: <5713.c377527606@nixpkgs.nixlore.dev>
In-Reply-To: <5713@nixpkgs.nixlore.dev>
References: <5713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5713#issuecomment-377527606
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After upgrading to the pre-release version of 18.03, i've got a similar issue in bash, but with `nix-repl` instead of `nix-env`.  Using `export NIX_REMOTE=daemon` helped... How can i fix this?
