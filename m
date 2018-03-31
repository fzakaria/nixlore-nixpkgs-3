From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: After upgrading to (preview) NixOS 18.03, nix-repl fails
Date: Sat, 31 Mar 2018 07:42:41 +0000
Message-ID: <38137.c377674105@nixpkgs.nixlore.dev>
In-Reply-To: <38137@nixpkgs.nixlore.dev>
References: <38137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38137#issuecomment-377674105
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the explanation.  Indeed, `nix repl` works for me.  So, are you saying that `nix-repl` is not expected to work any more?  If so, this can be closed.

However, shouldn't there be at least a deprecation warning when someone tries to use `nix-repl`?
