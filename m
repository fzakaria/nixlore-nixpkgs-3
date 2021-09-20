From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Removes zfs from only the "new_kernel" installer variants
Date: Mon, 20 Sep 2021 10:04:14 +0000
Message-ID: <59863.c922786035@nixpkgs.nixlore.dev>
In-Reply-To: <59863@nixpkgs.nixlore.dev>
References: <59863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59863#issuecomment-922786035
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see why ZFS should get special treatment, if it doesn't work on the latest kernel it should just be disabled. There are other uses of an OS than using only ZFS and latest kernel is important for newer hardware - laptops.

We could have another image with zfs and latest compatible kernel, but that's really another issue beyond fixing `new_kernel`.
