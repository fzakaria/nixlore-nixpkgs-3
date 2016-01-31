From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: External usb mounted only in ro
Date: Sun, 31 Jan 2016 09:13:54 +0000
Message-ID: <12705.c177446823@nixpkgs.nixlore.dev>
In-Reply-To: <12705@nixpkgs.nixlore.dev>
References: <12705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12705#issuecomment-177446823
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could it be NTFS? I had similar experience due to not having ntfs-3g and in-kernel driver only supporting reading.
