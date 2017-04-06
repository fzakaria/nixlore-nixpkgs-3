From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Feature request] Extensible submodules
Date: Thu, 06 Apr 2017 10:02:14 +0000
Message-ID: <24653.c292127485@nixpkgs.nixlore.dev>
In-Reply-To: <24653@nixpkgs.nixlore.dev>
References: <24653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24653#issuecomment-292127485
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see: `nixos/modules/tasks/filesystems.nix`, `nixos/modules/tasks/encrypted-devices.nix` and `nixos/modules/system/boot/stage-1.nix`. Last two modules use `options` argument, which is marked "obsolete" in `lib/options.nix`.

Replacing a module is a workaround, thanks (though didn't yet tested that).
