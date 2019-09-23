From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /dev/fuse permissions are too restrictive
Date: Mon, 23 Sep 2019 08:18:15 +0000
Message-ID: <68792.c534001704@nixpkgs.nixlore.dev>
In-Reply-To: <68792@nixpkgs.nixlore.dev>
References: <68792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68792#issuecomment-534001704
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

apparently that https://github.com/NixOS/nixpkgs/commit/d9b1256f9328e43aacf741ca5b8887ffbe578a21 broke `/dev/snd/seq` permissions for me, which are needed for `jack-session.service` https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/audio/jack.nix#L261
