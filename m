From: "zyansheep" <zyansheep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Graphics not working during NixOS Install
Date: Fri, 09 Oct 2020 12:52:20 +0000
Message-ID: <58275.c706162650@nixpkgs.nixlore.dev>
In-Reply-To: <58275@nixpkgs.nixlore.dev>
References: <58275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58275#issuecomment-706162650
X-GitHub-Login: zyansheep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same problem (on both arch and nixos) where the graphics would start to glitch a few seconds through startup. Adding `nomodeset` in grub seems to prevent that, however it also doesn't scale the console correctly.
