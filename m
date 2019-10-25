From: "v217" <v217@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: failure building hoogle env
Date: Fri, 25 Oct 2019 12:21:03 +0000
Message-ID: <71900.c546331681@nixpkgs.nixlore.dev>
In-Reply-To: <71900@nixpkgs.nixlore.dev>
References: <71900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71900#issuecomment-546331681
X-GitHub-Login: v217
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK I tried to reinstall everything too. And I did run into the same error with shh? Apparently I changed something since the last install. [ghcide](https://github.com/hercules-ci/ghcide-nix) uses an alternative haskell environment [haskell.nix](https://input-output-hk.github.io/haskell.nix). So I try to use haskell.nix. Because ghcide allready installs all the dependencies I need eg. ghci-pretty hoogle (except shh ...) . Do you know how to modify my `/home/v/.config/nixpkgs/config.nix` to reuse as much of the haskell.nix toolchain?
