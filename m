From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lenovo Ideapad Z510 doesn't resume after suspend
Date: Sun, 18 Sep 2016 23:33:27 +0000
Message-ID: <18356.c247890992@nixpkgs.nixlore.dev>
In-Reply-To: <18356@nixpkgs.nixlore.dev>
References: <18356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18356#issuecomment-247890992
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Figured out a buggy driver and made PR to nixos-hardware https://github.com/NixOS/nixos-hardware/pull/18

The debugging technique described in https://wiki.ubuntu.com/DebuggingKernelSuspend was really helpfull. At first I thought that disabling "nouveau" would stop xserver, but that was not the case.

In any case, this isn't NixOS problem at all.
