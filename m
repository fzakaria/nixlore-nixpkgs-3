From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Removes zfs from only the "new_kernel" installer variants
Date: Mon, 20 Sep 2021 10:15:26 +0000
Message-ID: <59863.c922794188@nixpkgs.nixlore.dev>
In-Reply-To: <59863@nixpkgs.nixlore.dev>
References: <59863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59863#issuecomment-922794188
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I personally don't mind removing ZFS from new_kernel ISOs (unconditionally).  Using `meta.broken` just seemed like a cheap compromise.
