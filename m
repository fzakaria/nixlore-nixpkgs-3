From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update configuration-common.nix
Date: Tue, 26 Jun 2018 21:00:59 +0000
Message-ID: <42629.c400460754@nixpkgs.nixlore.dev>
In-Reply-To: <42629@nixpkgs.nixlore.dev>
References: <42629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42629#issuecomment-400460754
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, either that's supposed to be `pkgs.stdenv.isDarwin or false` to handle a missing isDarwin attribute. Otherwise it's probably leftover from the previous condition.
