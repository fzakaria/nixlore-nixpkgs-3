From: "kimat" <kimat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonic-pi: 3.1.0 -> 3.2.0
Date: Sun, 31 May 2020 11:45:18 +0000
Message-ID: <82043.c636460025@nixpkgs.nixlore.dev>
In-Reply-To: <82043@nixpkgs.nixlore.dev>
References: <82043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82043#issuecomment-636460025
X-GitHub-Login: kimat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried this and it builds at least, which is better than current master.

When running `[nix-shell:~/.cache/nixpkgs-review/pr-82043]$ ./results/sonic-pi/bin/sonic-pi` :
I can see the splash screen, but it crashes after with the following report : https://gist.github.com/kimat/cc11355bb521df8d3034e1d3527f41ed

I have a similar issue if I don't use nixpkgs-review and just checkout this branch and build with `nix-build -A sonic-pi`.
