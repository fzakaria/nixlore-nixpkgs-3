From: "devhell" <devhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: exfat is marked as broken
Date: Wed, 09 Jan 2019 15:36:28 +0000
Message-ID: <53678.c452739839@nixpkgs.nixlore.dev>
In-Reply-To: <53678@nixpkgs.nixlore.dev>
References: <53678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53678#issuecomment-452739839
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe `nixpkgs.exfat` and `nixpkgs.exfat-utils`? I mount exFAT formatted usb drives usually via `udisksctl mount -b /dev/foo` and it works fine. I'm on unstable and running kernel 4.19.13 (at the moment due to VirtualBox issues), but it also worked fine for 4.20.
