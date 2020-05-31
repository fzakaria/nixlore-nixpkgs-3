From: "kimat" <kimat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonic-pi: 3.1.0 -> 3.2.0
Date: Sun, 31 May 2020 16:37:12 +0000
Message-ID: <82043.c636495242@nixpkgs.nixlore.dev>
In-Reply-To: <82043@nixpkgs.nixlore.dev>
References: <82043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82043#issuecomment-636495242
X-GitHub-Login: kimat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sohalt It was an issue with jack indeed.

I can now, confirm the following works :

- the package builds successfully using : `nixpkgs-review pr 82043`
- the app itself runs using `[nix-shell:~/.cache/nixpkgs-review/pr-82043-2]$ ./results/sonic-pi/bin/sonic-pi` : I managed to get it to play audio.
