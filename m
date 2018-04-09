From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualbox appliance: make /etc/nixos files mimic a fresh install
Date: Mon, 09 Apr 2018 03:37:09 +0000
Message-ID: <38429.c379620348@nixpkgs.nixlore.dev>
In-Reply-To: <38429@nixpkgs.nixlore.dev>
References: <38429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38429#issuecomment-379620348
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay I think I understand what you are wanting. You want there to be some example config and docs on how to edit it? Something like this:

https://github.com/nixos/nixpkgs/blob/master/nixos/modules/installer/tools/nixos-generate-config.pl#L554-L632

We can probably do this although it gets tricky with how this is all setup in https://github.com/NixOS/nixpkgs/blob/1e23a5a6e916ad5992916d7517af7b4fa928c812/nixos/modules/virtualisation/virtualbox-image.nix
