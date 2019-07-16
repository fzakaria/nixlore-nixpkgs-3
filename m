From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.azure-cli-core: 2.0.66 -> 2.0.68
Date: Tue, 16 Jul 2019 05:50:37 +0000
Message-ID: <64865.r262198243@nixpkgs.nixlore.dev>
In-Reply-To: <64865@nixpkgs.nixlore.dev>
References: <64865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64865#pullrequestreview-262198243
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Hey, finally get pinged as a maintainer, my first :)!

`nix-review` passes on NixOS
diff LGTM
python2 vs python3 namespacing looks good
leaf package

I had hopes and dreams of adding azure-cli support to nix and eventually azure support back to nixops. But holy crap is staying on top of the [breaking changes of azure-cli a pain](https://docs.microsoft.com/en-us/cli/azure/release-notes-azure-cli?view=azure-cli-latest). The `azure-sdk` does a lot better as it's pretty good about adhering to SemVer, but the breadth is also huge with 80 "small" namespace packages :(

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
