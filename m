From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bumblebee starts xorg with log file in nix store
Date: Tue, 08 Dec 2015 22:07:53 +0000
Message-ID: <11530.c163033474@nixpkgs.nixlore.dev>
In-Reply-To: <11530@nixpkgs.nixlore.dev>
References: <11530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11530#issuecomment-163033474
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very strange, let's try to debug this. Please apply http://lpaste.net/146755 (you can do this via `overrideDerivation`), run `bumblebeed -vvv` from `root` manually (don't forget to run `systemctl stop bumblebeed` before this!), run `optirun` and show us the `bumblebeed` output.
