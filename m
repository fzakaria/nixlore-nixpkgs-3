From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: installing sqitch from master on macOS fails
Date: Tue, 06 Mar 2018 23:49:40 +0000
Message-ID: <36139.c370971240@nixpkgs.nixlore.dev>
In-Reply-To: <36139@nixpkgs.nixlore.dev>
References: <36139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36139#issuecomment-370971240
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting rid of linux specific dependencies like `utillinux` or `glibc` is usually a good first step. A bunch of commands from utillinux are available but spread across a bunch of smaller packages like `darwin.basic_cmds`, nix-index is pretty useful to help locate these.
