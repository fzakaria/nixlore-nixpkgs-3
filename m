From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When /boot is full, system rebuilds fail
Date: Tue, 20 Aug 2024 08:04:44 +0000
Message-ID: <23926.c2298227719@nixpkgs.nixlore.dev>
In-Reply-To: <23926@nixpkgs.nixlore.dev>
References: <23926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23926#issuecomment-2298227719
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Technically not true still. IIRC boot entries remain after a collect-garbage call, though depending on whether your system copies the initrd or symlinks it, it wont affect your boot size at all. Point still stands that boot isnt cleaned up until activation, either via reboot or manually running it
