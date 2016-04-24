From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS installer tests: Add a test using Gummiboot
Date: Sun, 24 Apr 2016 20:13:40 +0000
Message-ID: <14957.c214030446@nixpkgs.nixlore.dev>
In-Reply-To: <14957@nixpkgs.nixlore.dev>
References: <14957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14957#issuecomment-214030446
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg Wow that was fast. Looks good, I'm giving it a try.
@shlevy Are you sure? [This](https://github.com/dezgeg/nixpkgs/blob/1feed61164b5a115133b8d9ccb3492ccc8afd65e/nixos/tests/installer.nix#L60) should force Qemu to boot with only UEFI support. The same is done for the ISO booting tests.
