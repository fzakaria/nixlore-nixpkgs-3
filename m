From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-image: switch to use the common make-disk-image.nix
Date: Tue, 25 Apr 2017 12:48:50 +0000
Message-ID: <25197.c297019087@nixpkgs.nixlore.dev>
In-Reply-To: <25197@nixpkgs.nixlore.dev>
References: <25197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25197#issuecomment-297019087
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Phreedom doesn't seem to have time but mentioned on IRC that https://bugs.launchpad.net/qemu/+bug/1490611 was the source of the weird size calculations, so a recent version of qemu should be enough to fix it.

I'll see if I can get myself an Azure account in the next few days to spin up an image before I merge this, if someone else can't test it first.
