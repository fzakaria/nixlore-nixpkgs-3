From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] nixos/refind: init
Date: Thu, 29 Apr 2021 01:22:50 +0000
Message-ID: <58121.c828882930@nixpkgs.nixlore.dev>
In-Reply-To: <58121@nixpkgs.nixlore.dev>
References: <58121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58121#issuecomment-828882930
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thinking like Ryuuguin Seiya, the Overly Cautious Hero, how could we devise an intermediate phase? 

I am thinking in something like that:

- Start in GRUB;
- Put an option "Boot refind" in GRUB menu

This way, if refind does not boot, then it is just a matter of reboot the system and use the GRUB options.
