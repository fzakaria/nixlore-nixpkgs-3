From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: exfat is marked as broken
Date: Thu, 24 Jan 2019 07:10:33 +0000
Message-ID: <53678.c457090969@nixpkgs.nixlore.dev>
In-Reply-To: <53678@nixpkgs.nixlore.dev>
References: <53678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53678#issuecomment-457090969
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tbenst can you write your `/nix/var/nix/profiles/per-user/root/channels/nixos/pkgs/os-specific/linux/exfat/default.nix` to a gist? i also checked out the latest unstable channel (`wget https://nixos.org/channels/nixos-unstable/nixexprs.tar.xz`) but for me on line 31 there is nothing which would justify an assertion: https://gist.github.com/makefu/f6638d5df2e025728eec0cb44f7fa14a

you were updating the channel as the user `root` right?
