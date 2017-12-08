From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Intel Parallel Studio stdenv
Date: Fri, 08 Dec 2017 14:19:34 +0000
Message-ID: <32434.c350273975@nixpkgs.nixlore.dev>
In-Reply-To: <32434@nixpkgs.nixlore.dev>
References: <32434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32434#issuecomment-350273975
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd also love to have this in nixpkgs. Some googling revealed that most of the work has already been done by: @adevress and @tristan0x in https://github.com/BlueBrain/bbp-nixpkgs/blob/e4549bea9fddc95e77de144b7c0bdee92e5b1f90/proprietary/default.nix#L71
I think we should try to move this into nixpkgs, even if it means it might bit-rot over time since we can't use it on hydra.
