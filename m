From: "nacno-toporiame" <nacno-toporiame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-vpn: disable Python metadata check
Date: Sat, 26 Dec 2026 12:12:53 +0000
Message-ID: <607213.rc5060415824@nixpkgs.nixlore.dev>
In-Reply-To: <607213.rc5060180058@nixpkgs.nixlore.dev>
References: <607213@nixpkgs.nixlore.dev> <607213.rc5060180058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607213#discussion_r5060415824
X-GitHub-Login: nacno-toporiame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226121253.RcjEZCWoCjz7jkNmeONaFRHq3q9Uef1KBHclvDTFPQI@z>

> diff --git a/pkgs/by-name/pr/proton-vpn/linux.nix b/pkgs/by-name/pr/proton-vpn/linux.nix

I don't know much about darwin, and whether shipping it under the same package name is reasonable.

~But beside that, isn't darwin support deprecated since nixpkgs 26.11 anyway?~ I went read the release notes again and it seems I misinterpreted what's happening.
