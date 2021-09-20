From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Removes zfs from only the "new_kernel" installer variants
Date: Mon, 20 Sep 2021 09:31:49 +0000
Message-ID: <59863.c922767126@nixpkgs.nixlore.dev>
In-Reply-To: <59863@nixpkgs.nixlore.dev>
References: <59863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59863#issuecomment-922767126
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, perhaps you meant the fact that we don't have new_kernel ISOs on 21.05 anymore due to ZFS?  (combination mentioned in [Graham's blog post](https://grahamc.com/blog/nixos-on-framework); it's `meta.broken`)
