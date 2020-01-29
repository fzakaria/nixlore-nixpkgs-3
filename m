From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/qemu-vm: Option to use squashfs Nix store closure instead of virtfs access to host's store
Date: Wed, 29 Jan 2020 19:01:55 +0000
Message-ID: <72354.c579908643@nixpkgs.nixlore.dev>
In-Reply-To: <72354@nixpkgs.nixlore.dev>
References: <72354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72354#issuecomment-579908643
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to rebase on top of #55645.  I confirm that login, upnp, installer, virtualbox, and the new test pass on x86_64-linux.
