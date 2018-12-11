From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: fix inverted assertion
Date: Tue, 11 Dec 2018 22:43:30 +0000
Message-ID: <51836.c446391112@nixpkgs.nixlore.dev>
In-Reply-To: <51836@nixpkgs.nixlore.dev>
References: <51836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51836#issuecomment-446391112
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`services.xserver.displayManager.gdm.wayland = true` is the default, according to `man configuration.nix`.
