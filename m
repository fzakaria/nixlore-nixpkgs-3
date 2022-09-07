From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cinnamon.updateScript: add updateScript
Date: Wed, 07 Sep 2022 04:21:01 +0000
Message-ID: <78729.c1238890579@nixpkgs.nixlore.dev>
In-Reply-To: <78729@nixpkgs.nixlore.dev>
References: <78729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78729#issuecomment-1238890579
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IFD?

I don't really know, maybe [this](https://github.com/NixOS/nixpkgs/blob/7a22a6a26f402d33121f834d1af87cb6eed75390/pkgs/desktops/cinnamon/gh_update/default.nix#L9) is a case of [IFD](https://nixos.wiki/wiki/Import_From_Derivation)? :thinking: 

P.s.: Nowadays there is `gitUpdater`, is it possible to use it (example in #181225)? I guess it should just work for most case [^1] with `ignoredVersions = "master*";`.

[^1]: Mint themes and icons [don't tag releases](https://github.com/linuxmint/mint-themes/issues/332), and I haven't found upstream git repo for [mint-artwork](http://packages.linuxmint.com/pool/main/m/mint-artwork/) yet.
