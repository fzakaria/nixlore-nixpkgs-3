From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install: re-enable --chroot option
Date: Thu, 31 Aug 2017 15:13:57 +0000
Message-ID: <28777.c326327294@nixpkgs.nixlore.dev>
In-Reply-To: <28777@nixpkgs.nixlore.dev>
References: <28777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28777#issuecomment-326327294
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there was also a weird quick in how `--chroot` was parsed in the old version
it takes an optional argument, what to run in the chroot, which defaults to the shell
and the arg parsing treats `--chroot --mnt /mnt` as running `--mnt` in the chroot
