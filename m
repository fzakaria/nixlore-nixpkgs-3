From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.HsYAML-aeson failed to build on 20.03
Date: Mon, 23 Mar 2020 04:35:32 +0000
Message-ID: <83176.c602380344@nixpkgs.nixlore.dev>
In-Reply-To: <83176@nixpkgs.nixlore.dev>
References: <83176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83176#issuecomment-602380344
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to be working on the current `haskell-updates` branch.

`HsYAML-aeson` probably just needs some overrides to either be jailbroken or use a different version of `HsYAML`.

Please feel free to send a PR to the `release-20.03` branch fixing this.
