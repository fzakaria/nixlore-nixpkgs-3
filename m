From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildLayeredImage creates skewed sized layers
Date: Mon, 03 Aug 2020 16:20:39 +0000
Message-ID: <48462.c668113563@nixpkgs.nixlore.dev>
In-Reply-To: <48462@nixpkgs.nixlore.dev>
References: <48462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48462#issuecomment-668113563
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See the discussion here between Fare and gchristensen: https://logs.nix.samueldr.com/nixos/2020-07-24#3773968

Another feature that could help alleviate the pain would be if buildLayeredImage accepted a buildImage as initial input and/or let me specify some of the exact layers I want, with e.g. "just this package" or "all these packages", then filled the blanks.
