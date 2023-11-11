From: "dalvescb" <dalvescb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [git] pick `ssh` from `$PATH` instead of hardcoding our own (less featureful) one
Date: Sat, 11 Nov 2023 20:52:06 +0000
Message-ID: <58132.c1806914407@nixpkgs.nixlore.dev>
In-Reply-To: <58132@nixpkgs.nixlore.dev>
References: <58132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58132#issuecomment-1806914407
X-GitHub-Login: dalvescb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a way to pick ssh from $PATH in a nix shell while still supplying openssh in the shell for dependency purposes?
