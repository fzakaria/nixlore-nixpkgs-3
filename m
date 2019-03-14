From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cargo-vendor: 0.1.13 -> 0.1.23
Date: Thu, 14 Mar 2019 11:06:46 +0000
Message-ID: <57017.c472805380@nixpkgs.nixlore.dev>
In-Reply-To: <57017@nixpkgs.nixlore.dev>
References: <57017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57017#issuecomment-472805380
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill I tried to again on a newly installed NixOS packet.net machine. Cloned nixpkgs and ran `nix-build -I nixpkgs=. '<nixpkgs>' -A parity.cargoDeps --check`. Segfaults like on all my other machines.

What differences are there between our systems?
