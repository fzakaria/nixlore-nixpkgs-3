From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bootstrap a nix store in a docker image
Date: Thu, 24 Aug 2017 14:45:40 +0000
Message-ID: <28535.c324656913@nixpkgs.nixlore.dev>
In-Reply-To: <28535@nixpkgs.nixlore.dev>
References: <28535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28535#issuecomment-324656913
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our disk image building machinery does a lot of this. Check how `nixos-prepare-root.sh` works for example.
