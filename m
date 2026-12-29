From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `cxxbridge` related build failure: `taskwarrior3` & `katvan`
Date: Tue, 29 Dec 2026 10:02:55 +0000
Message-ID: <608140.c8181802665@nixpkgs.nixlore.dev>
In-Reply-To: <608140@nixpkgs.nixlore.dev>
References: <608140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608140#issuecomment-8181802665
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229100255.fCBNyNBFl5zxkjMyX4-P9UwJ7lxp6oQn28PVyfC_p_A@z>

That's probably a false observation - you need to test the build of taskwarrior from nixpkgs, with nix, and with the rust toolchain you wish to test with. That test seems to not use the Nix sandbox, which disallows Internet connection during build.
