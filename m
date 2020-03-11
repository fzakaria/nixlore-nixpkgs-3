From: "pio2398" <pio2398@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fuse doesn't work in appimage runned via appimage-run
Date: Wed, 11 Mar 2020 08:09:01 +0000
Message-ID: <81208.c597497428@nixpkgs.nixlore.dev>
In-Reply-To: <81208@nixpkgs.nixlore.dev>
References: <81208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81208#issuecomment-597497428
X-GitHub-Login: pio2398
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I can help in managing. Unfortunately this link will work only for short time. I tried to implement solution from this: https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=pcloud-drive but it's also not perfect because you can't select fixed version number. So after some time build will start failing because of checksum mismatch. Thanks for link I also tried to similar solution but I always ended empty dir without any error.
There is also open source version without GUI https://github.com/pcloudcom/console-client but compiling it is nightmare - even on "normal" Linux distro. I have seen unofficial fix that make compilation simpler but I can't find link now. It's maybe usefully for debuging.
