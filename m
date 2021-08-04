From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Removes zfs from only the "new_kernel" installer variants
Date: Wed, 04 Aug 2021 01:04:44 +0000
Message-ID: <59863.c892278650@nixpkgs.nixlore.dev>
In-Reply-To: <59863@nixpkgs.nixlore.dev>
References: <59863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59863#issuecomment-892278650
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess we could really go with the plan I previously proposed:

 - https://github.com/NixOS/nixpkgs/pull/59863#issuecomment-536208982

And deprecate the "unqualified" iso names. We could go with that scheme *without producing all variants*. E.g. produce only "lts+zfs", but (try to) produce "latest+zfs", and produce "latest+none".
