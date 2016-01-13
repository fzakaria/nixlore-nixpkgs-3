From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fglrx: fix fglrx_dri.so
Date: Wed, 13 Jan 2016 07:47:09 +0000
Message-ID: <11817.c171207334@nixpkgs.nixlore.dev>
In-Reply-To: <11817@nixpkgs.nixlore.dev>
References: <11817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11817#issuecomment-171207334
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you look at the ati-drivers branch in my nixpkgs fork I just comited some more fixes. These may help.
Do a rebuild boot to test and power off the machine instead of rebooting. I see a black screen if I update ati-drivers and do a reboot.
I am going to look at glxinfo but first I need to bisect why amdcccle has stopped working.
fglrx is a PITA but I'm sure we will get there in the end guys :)
