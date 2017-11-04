From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chroot-user: rewrite in C, drop CHROOTENV_EXTRA_BINDS
Date: Sat, 04 Nov 2017 08:55:40 +0000
Message-ID: <31182.c341881905@nixpkgs.nixlore.dev>
In-Reply-To: <31182@nixpkgs.nixlore.dev>
References: <31182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31182#issuecomment-341881905
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar On https://github.com/NixOS/nixpkgs/pull/16030#issuecomment-224134361:

I would really like to see experimental branch that uses `/etc/ld-nix.so.cache` to find libraries. This would fix https://github.com/NixOS/nixpkgs/issues/21109, RPG Maker MV on Steam, and probably quite a few other games too: it is common for games to have a start script that overrides `LD_LIBRARY_PATH`. Nagging game developers to fix the problem usually doesn't help.
