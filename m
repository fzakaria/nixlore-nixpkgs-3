From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Laptop won't suspend, just locks up
Date: Tue, 21 Nov 2017 03:11:40 +0000
Message-ID: <31831.c345903574@nixpkgs.nixlore.dev>
In-Reply-To: <31831@nixpkgs.nixlore.dev>
References: <31831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31831#issuecomment-345903574
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you really have time, then go through https://wiki.ubuntu.com/DebuggingKernelSuspend

I found a buggy driver for Lenovo Z510 suspend problem with it (https://github.com/NixOS/nixos-hardware/blob/a64cf32a57850f204a90d15e6d981a51710f3243/lenovo/ideapad/z510.nix#L8-L10)
