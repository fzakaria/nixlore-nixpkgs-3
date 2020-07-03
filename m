From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grub: Add `boot.loader.grub.extraGrubInstallArgs` option
Date: Fri, 03 Jul 2020 02:42:36 +0000
Message-ID: <85895.c653306643@nixpkgs.nixlore.dev>
In-Reply-To: <85895@nixpkgs.nixlore.dev>
References: <85895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85895#issuecomment-653306643
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: Now

* [ ] Based upon #92122, merge that first

And I've written a repo with a VM test that makes it trivial to test this change:

https://github.com/nh2/nixos-vm-examples

In particular: https://github.com/nh2/nixos-vm-examples/blob/0b29937fcb23424b95aa98121c94db02fd9b920d/grub-test-vm/configuration.nix
