From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot install NixOS on btrfs encrypted root
Date: Mon, 01 Aug 2016 10:27:44 +0000
Message-ID: <15786.c236545164@nixpkgs.nixlore.dev>
In-Reply-To: <15786@nixpkgs.nixlore.dev>
References: <15786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15786#issuecomment-236545164
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zarelit I think it should be possible to write a test; see for example the current rootfs-on-luks test at https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/installer.nix#L346.

Anyway, I suggest closing this issue until it can be confirmed.
