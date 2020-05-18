From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/binfmt: move systemd-binfmt.service to binfmt module
Date: Mon, 18 May 2020 09:28:33 +0000
Message-ID: <87742.c630061761@nixpkgs.nixlore.dev>
In-Reply-To: <87742@nixpkgs.nixlore.dev>
References: <87742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87742#issuecomment-630061761
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a small VM test to verify `boot.binfmt.emulatedSystems` still works after this change, and rebased on master.

I picked the configuration example from [`NixOS_on_ARM#Compiling_through_QEMU`](https://nixos.wiki/wiki/NixOS_on_ARM#Compiling_through_QEMU).
