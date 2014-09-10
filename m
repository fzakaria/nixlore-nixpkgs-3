From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuse: /dev/fuse should have fuse group
Date: Wed, 10 Sep 2014 12:16:54 +0000
Message-ID: <4011.c55106592@nixpkgs.nixlore.dev>
In-Reply-To: <4011@nixpkgs.nixlore.dev>
References: <4011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4011#issuecomment-55106592
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll close this PR, because `services.udev.packages = [ pkgs.fuse ];` in `/etc/nixos/configuration.nix` fixes it, and I don't know of an elegant way to add this default to the package derivation without making a nixos module.
