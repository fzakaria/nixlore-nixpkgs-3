From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Grub config corrupted rendering system unbootable
Date: Fri, 12 Feb 2016 13:02:10 +0000
Message-ID: <12949.c183316188@nixpkgs.nixlore.dev>
In-Reply-To: <12949@nixpkgs.nixlore.dev>
References: <12949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12949#issuecomment-183316188
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti reverted this in a1fa485378f3c17946c138935fd46be2178da389. The original patch very wrong to me, since paths in grub.cfg are generally not absolute but relative to the boot disk.
