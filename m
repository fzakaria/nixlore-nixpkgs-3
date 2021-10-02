From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Removes zfs from only the "new_kernel" installer variants
Date: Sat, 02 Oct 2021 07:59:21 +0000
Message-ID: <59863.c932705760@nixpkgs.nixlore.dev>
In-Reply-To: <59863@nixpkgs.nixlore.dev>
References: <59863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59863#issuecomment-932705760
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another option not mentioned above would be to use `zfs.latestCompatibleLinuxPackages` (which exists already), i.e. for new_kernel images use possibly a slightly older kernel.

Yes, it would be a special treatment for ZFS.  I don't use ZFS myself, but I can understand it's hard to install with ZFS on newer HW without some image like this &ndash; such argument does not hold in other cases like nvidia drivers AFAIK.
