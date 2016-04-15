From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "How to install NixOS from Linux" instructions don't work
Date: Fri, 15 Apr 2016 05:44:09 +0000
Message-ID: <14680.c210295540@nixpkgs.nixlore.dev>
In-Reply-To: <14680@nixpkgs.nixlore.dev>
References: <14680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14680#issuecomment-210295540
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chris-martin I'm assuming that you copied `nix/store` from the live-cd into `$installPrefix/nix/store` and then called `chroot $installPrefix /nix/store/*-nixos-*/init`? Looks to me like that _should_ work.
