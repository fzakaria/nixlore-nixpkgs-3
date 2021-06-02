From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rock64 SD image support
Date: Wed, 02 Jun 2021 18:22:35 +0000
Message-ID: <35166.c853279646@nixpkgs.nixlore.dev>
In-Reply-To: <35166@nixpkgs.nixlore.dev>
References: <35166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35166#issuecomment-853279646
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is nothing left actionable for us here.

We have [community-based documentation](https://nixos.wiki/wiki/NixOS_on_ARM/PINE64_ROCK64), and also some support in [Mic92's tooling](https://github.com/Mic92/nixos-aarch64-images) for the board.

I see no value in those vague "`$BOARD` support" issues. They will never get closed if we don't close them the moment the generic image is found to be bootable, as it will serve as a hoard of misc. issues, and becomes hard to understand.

If the generic SD image is bootable (assuming a proper IBF [Initial Boot Firmware, e.g. U-Boot] is booting the board), then this issue should be closed.

As I understand it, booting the Rock64, even if HDMI and USB3 does not work out of the box with the generic SD image, is working fine. Those last issues are upstream issues.

Users may want to open a tracking issue for those mainline problems, but if someone does, please keep it updated with frequent tests and relevant information from upstream sources (e.g. the mailing lists).

If you have a specific issue about the Rock64, please open a **new issue** *about that specific problem*.

Feel free to reference this issue when opening a new issue about the Rock64.
