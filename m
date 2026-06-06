From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature Request - Wireless Regulatory Domain
Date: Sat, 06 Jun 2026 18:41:36 +0000
Message-ID: <25378.c4640000835@nixpkgs.nixlore.dev>
In-Reply-To: <25378@nixpkgs.nixlore.dev>
References: <25378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25378#issuecomment-4640000835
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot access 6G bands without `iw reg set`. I think this is a pretty important feature missing.

fyi archlinux uses a udev rules that runs a script that runs `iw reg set`: https://gitlab.archlinux.org/archlinux/packaging/packages/wireless-regdb/-/blob/main/85-regulatory.rules?ref_type=heads
