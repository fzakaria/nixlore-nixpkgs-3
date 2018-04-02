From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Fix environment type -> allows overriding
Date: Mon, 02 Apr 2018 22:51:48 +0000
Message-ID: <38356.c378071273@nixpkgs.nixlore.dev>
In-Reply-To: <38356@nixpkgs.nixlore.dev>
References: <38356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38356#issuecomment-378071273
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, these values get converted to a string here: https://github.com/NixOS/nixpkgs/blob/00fc66dc7dcda7fc38a9cc7f4dbd7bb66f28c5f9/nixos/modules/system/boot/systemd.nix#L321-L324
