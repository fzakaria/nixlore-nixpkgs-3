From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to mount a USB-connected Android device
Date: Mon, 06 Aug 2018 09:41:58 +0000
Message-ID: <23186.c410650366@nixpkgs.nixlore.dev>
In-Reply-To: <23186@nixpkgs.nixlore.dev>
References: <23186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23186#issuecomment-410650366
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c 
Thanks, that was it. `sudo go-mtpfs /mnt` works (`mtpfs` gives me some protocol error).
