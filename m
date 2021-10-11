From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When /boot is full, system rebuilds fail
Date: Mon, 11 Oct 2021 23:07:07 +0000
Message-ID: <23926.c940506846@nixpkgs.nixlore.dev>
In-Reply-To: <23926@nixpkgs.nixlore.dev>
References: <23926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23926#issuecomment-940506846
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I know with EFI its also possible to have multiple EFI partitions (doesn't have to be the first one) so you can probably also add one at the end of the root Partition (optionally shrink it). Then the bootloader needs to take care of switching or you need to switch in the EFI menu.
