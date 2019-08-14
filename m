From: "wirew0rm" <wirew0rm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidiaLegacy390 fails to build with linux_latest
Date: Wed, 14 Aug 2019 15:43:43 +0000
Message-ID: <65219.c521301852@nixpkgs.nixlore.dev>
In-Reply-To: <65219@nixpkgs.nixlore.dev>
References: <65219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65219#issuecomment-521301852
X-GitHub-Login: wirew0rm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth, I get the same error on 19.03 using the regular nvidia package and linuxPackages_latest.

Edit:
Just updated to 19.09. I had solved this in 19.03 by using linuxPackages_5_1, which was removed in 19.09, but now the nvidia package works with linuxPackages_latest. Not sure if it was fixed in the nvidia package or in the kernel.
