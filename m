From: "cwyc" <cwyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] WIP: Sign systemd boot EFI images for secure booting.
Date: Thu, 10 Jun 2021 05:04:37 +0000
Message-ID: <53901.c858302635@nixpkgs.nixlore.dev>
In-Reply-To: <53901@nixpkgs.nixlore.dev>
References: <53901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53901#issuecomment-858302635
X-GitHub-Login: cwyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for this module.
I've managed to update it to nixos 21.05:
https://github.com/cwyc/nixpkgs/tree/secure-boot-rebased-21.05/nixos/modules/system/boot/loader/systemd-boot
And I've adapted it as an importable module, with the options renamed to `boot.loader.systemd-boot-secure`:
https://gist.github.com/cwyc/9de83566c92bdabd000256ed49312a53
