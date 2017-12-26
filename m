From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Elixir: init 1.6-rc.0
Date: Tue, 26 Dec 2017 02:35:09 +0000
Message-ID: <33034.r85503165@nixpkgs.nixlore.dev>
In-Reply-To: <33034@nixpkgs.nixlore.dev>
References: <33034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33034#pullrequestreview-85503165
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin
```
error: while evaluating the attribute ‘args’ of the derivation ‘elixir-1.6.0-rc.0’ at /Users/<...>/.nix-test-rs/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/<...>/pkgs/stdenv/generic/make-derivation.nix:98:11:
couldn't change to directory of ‘/nix/var/nix/daemon-socket/socket’: No such file or directory
```
