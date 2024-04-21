From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Grub should check if kernel/initrd/init exist while generating the grub.cfg
Date: Sun, 21 Apr 2024 06:22:21 +0000
Message-ID: <17531.c2067922959@nixpkgs.nixlore.dev>
In-Reply-To: <17531@nixpkgs.nixlore.dev>
References: <17531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17531#issuecomment-2067922959
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing while triaging, I don't think this specific 2016 issue is an issue anymore.

@domenkozar: feel free to re-open if you are hitting what you think is the same failure. I've never heard of anything like that since I've begun using NixOS in early 2017. I believe the scripts and our handling of boot files also have changed a lot since.

Anyone else: feel free to cross-reference this issue in a new issue if you think it is relevant to any issue you may be encountering related to GRUB and the way we handle boot entries.
