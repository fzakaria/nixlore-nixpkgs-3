From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install --chroot ignored
Date: Thu, 31 Aug 2017 01:43:51 +0000
Message-ID: <28251.c326165521@nixpkgs.nixlore.dev>
In-Reply-To: <28251@nixpkgs.nixlore.dev>
References: <28251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28251#issuecomment-326165521
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I get what it's supposed to do. `--chroot` is just "set up a few bind mounts like /proc to make it look legit, and then chroot", right? It has nothing to do with installation except that one might want to use it to test a fresh install (but one might also want to use it to test an unfresh install mounted on another machine, or something).
