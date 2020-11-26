From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use F2FS instead of ext4 in SD card images
Date: Thu, 26 Nov 2020 09:25:41 +0000
Message-ID: <42242.c734180937@nixpkgs.nixlore.dev>
In-Reply-To: <42242@nixpkgs.nixlore.dev>
References: <42242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42242#issuecomment-734180937
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It might be a few days before I'm able to tidy this up and get it PR ready.
>
> Things left to do:
can you also maybe increase the firmware partition size a bit? Pi 4
stores kernels on it, and other images will do so too... I would love
for it to be at least double the size by default (256M vs 128M)
