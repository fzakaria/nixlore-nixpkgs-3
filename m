From: "expenses" <expenses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When /boot is full, system rebuilds fail
Date: Sun, 19 Jan 2025 09:55:56 +0000
Message-ID: <23926.c2600787607@nixpkgs.nixlore.dev>
In-Reply-To: <23926@nixpkgs.nixlore.dev>
References: <23926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23926#issuecomment-2600787607
X-GitHub-Login: expenses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think having a nixos-specific or at least nixos-aware garbage collection tool would be a good start. https://nixos.wiki/wiki/Bootloader#Keeping_kernels.2Finitrd_on_the_main_partition seems to be the way to solve this issue via config, but it took me some serious effort to find that solution.
