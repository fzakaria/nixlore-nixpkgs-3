From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] WIP: EDK2, OVMF.fd: fixes for cross-compilation + dependencies + armv7l
Date: Wed, 02 Jan 2019 06:17:18 +0000
Message-ID: <53064.c450792837@nixpkgs.nixlore.dev>
In-Reply-To: <53064@nixpkgs.nixlore.dev>
References: <53064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53064#issuecomment-450792837
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[In another branch](https://github.com/samueldr/nixpkgs/tree/tianocore/raspberrypi3), building-up from the cross-compilation branch, I'm working on making the EDK2 stuff more re-usable through making use of it to build a Raspberry Pi 3 UEFI implementation. I don't think I'm going as far as you're suggesting, but I think the end-result is better and easier to follow along. Though, this makes fixing things here annoying as some of the things are going to be removed :).

Thanks for the review, it really helps get those things together.
