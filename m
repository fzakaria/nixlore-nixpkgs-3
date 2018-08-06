From: "castilma" <castilma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to mount a USB-connected Android device
Date: Mon, 06 Aug 2018 22:19:25 +0000
Message-ID: <23186.c410871021@nixpkgs.nixlore.dev>
In-Reply-To: <23186@nixpkgs.nixlore.dev>
References: <23186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23186#issuecomment-410871021
X-GitHub-Login: castilma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Am 6. August 2018 11:42:03 MESZ schrieb Francesco Gazzetta <notifications@github.com>:
>@7c6f434c
>Thanks, that was it. `sudo go-mtpfs /mnt` works (`mtpfs` gives me some
>protocol error).

Does adding your user to the plugdev group make it work without sudo?
