From: "gshpychka" <gshpychka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When /boot is full, system rebuilds fail
Date: Tue, 16 Sep 2025 15:46:54 +0000
Message-ID: <23926.c3299367893@nixpkgs.nixlore.dev>
In-Reply-To: <23926@nixpkgs.nixlore.dev>
References: <23926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23926#issuecomment-3299367893
X-GitHub-Login: gshpychka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another workaround is increasing the boot partition if you have any available unallocated space next to it. I increased mine to around 800MB (since that's how much I had available) and don't have any issues anymore.

I dualboot Windows and NixOS, and I installed Windows first, so it was Windows that created my boot partition - its default is 100MB, which is not nearly enough if you dualboot and/or change kernel versions semi-regularly.
