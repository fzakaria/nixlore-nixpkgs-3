From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QEMU segfault when a test VM is interactively started
Date: Mon, 01 Jun 2020 21:08:14 +0000
Message-ID: <69158.c637102669@nixpkgs.nixlore.dev>
In-Reply-To: <69158@nixpkgs.nixlore.dev>
References: <69158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69158#issuecomment-637102669
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems `nixos-run-vms` simply invokes `qemu-kvm`, and wrapping gtk binaries is as simple as https://github.com/NixOS/nixpkgs/pull/89328, so I opened this PR. @nlewo, I'd appreciate if you could test this, as I wasn't able to reproduce this issue locally.
