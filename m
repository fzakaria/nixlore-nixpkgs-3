From: "smravec" <smravec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: add option for silent boot
Date: Wed, 05 Apr 2023 23:01:04 +0000
Message-ID: <32555.c1498261103@nixpkgs.nixlore.dev>
In-Reply-To: <32555@nixpkgs.nixlore.dev>
References: <32555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32555#issuecomment-1498261103
X-GitHub-Login: smravec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone new to nixos wondering how to do this check out my dotfiles: https://github.com/smravec/nixos-config (look in the ./nixos/silent-boot/* and in ./nixos/configuration.nix files, and essentially what I have done is disabled the scripts that dont respect the kernel params and imported back a modified version of them that has all the lines with echo removed )
