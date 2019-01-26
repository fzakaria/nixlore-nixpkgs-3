From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: make systemd-nspawn work out of the box on a NixOS root filesystem
Date: Sat, 26 Jan 2019 21:55:18 +0000
Message-ID: <35364.c457869186@nixpkgs.nixlore.dev>
In-Reply-To: <35364@nixpkgs.nixlore.dev>
References: <35364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35364#issuecomment-457869186
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst the main question is, what happens when you do `cat /var/lib/containers/db2/etc/os-release` on a host system where `/nix/store` does not exist, i.e. that neither NixOS nor has nix installed?
