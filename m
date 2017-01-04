From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `intero` is broken: `stack` cannot run `intero`
Date: Wed, 04 Jan 2017 01:12:27 +0000
Message-ID: <21495.c270271060@nixpkgs.nixlore.dev>
In-Reply-To: <21495@nixpkgs.nixlore.dev>
References: <21495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21495#issuecomment-270271060
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@anderspapitto, citizens celebrated -- the addition of `system-ghc: true` to `~/.stack/config.yaml` was the solution (that is on top of disabled "nix support")!
The `stack`/`intero` combo from fresh `nixpkgs` (`614ae8f66042dd9337d8fbc1375abc2cea700d39`, 2016-12-29) picks up the nix-constructed environment and boots up instantly!
