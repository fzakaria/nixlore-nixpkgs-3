From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlab: 1.10.0 -> 2.0.0
Date: Tue, 21 Apr 2020 04:45:45 +0000
Message-ID: <85640.c616949137@nixpkgs.nixlore.dev>
In-Reply-To: <85640@nixpkgs.nixlore.dev>
References: <85640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85640#issuecomment-616949137
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why do you need the wrapper? `texlive` and `texlab` seem to be perfectly composable right now – they just need to be installed together in nix-env/configure.nix/nix-shell.
