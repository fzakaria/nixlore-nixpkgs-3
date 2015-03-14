From: "kylescottmcgill" <kylescottmcgill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: increase the size of efi-image where needed
Date: Sat, 14 Mar 2015 01:14:17 +0000
Message-ID: <6796.c79633846@nixpkgs.nixlore.dev>
In-Reply-To: <6796@nixpkgs.nixlore.dev>
References: <6796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6796#issuecomment-79633846
X-GitHub-Login: kylescottmcgill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah to be honest, i dont know if this would actually be needed (using a 512MB parition for EFI). Its just on some sticks (albeit older sticks) we may run into compatibility issues with aligned sectors. However, I do personally like the auto size detection, makes things compact. Maybe its better leaving it at, "if this happens in the future, then increase it, otherwise its not needed." On sticks produced these days the limit has been dropped to 32MB worth of aligned sectors (more advance or something). This is according to the Archlinux Wiki on UEFI.
