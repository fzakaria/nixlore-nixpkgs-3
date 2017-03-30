From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_bitlbee-facebook:_2015-08-27_=E2=86=92_1.1.0?=
Date: Thu, 30 Mar 2017 09:51:05 +0000
Message-ID: <24454.c290360243@nixpkgs.nixlore.dev>
In-Reply-To: <24454@nixpkgs.nixlore.dev>
References: <24454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24454#issuecomment-290360243
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92, possibly, yes. Because all older versions won’t work at all, after the protocol change.

Or you can copy my approach to `configuration.nix`: https://github.com/michalrus/dotfiles/blob/73b20f7a9069a162e925f9bd10e82cd74c67e0a5/.nixos-config.symlink/pkgs/default.nix#L44 :grin:
