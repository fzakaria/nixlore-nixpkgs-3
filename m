From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-rock64: kernel for Rock64 and RockPro64 systems
Date: Sat, 25 Apr 2020 16:58:58 +0000
Message-ID: <86007.c619409810@nixpkgs.nixlore.dev>
In-Reply-To: <86007@nixpkgs.nixlore.dev>
References: <86007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86007#issuecomment-619409810
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@prusnak I tried to respond to you on IRC, but you weren't online

I don't know what the PCIe issue is, other than that it is known to be finicky.

I'm not really sure I want my kernel to be included in an official capacity in nixpkgs, since I sometimes don't update it for months at a time. I particularly don't want the 4.19 branch to be included since I haven't updated it for a long time and I no longer use it.

I think this may be more appropriate for the [nixos-hardware](https://github.com/NixOS/nixos-hardware) repository.
