From: "JJJollyjim" <JJJollyjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: add option to use qboot
Date: Thu, 04 Jun 2020 11:44:04 +0000
Message-ID: <88574.c638796798@nixpkgs.nixlore.dev>
In-Reply-To: <88574@nixpkgs.nixlore.dev>
References: <88574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88574#issuecomment-638796798
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli If you're not aware, that status quo is that only this output (from SeaBIOS) is shown on the display, up until the getty part:
![image](https://user-images.githubusercontent.com/691552/83752656-01f3b500-a6bd-11ea-84a4-73f06aaad430.png)

The kernel logs all go to the serial console, i.e. the output of nix-build - imo this is probably the most useful place for them to be.
