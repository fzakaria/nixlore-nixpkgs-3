From: "robberer" <robberer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox: Segmentation fault when open a file dialog
Date: Tue, 30 Dec 2014 17:54:34 +0000
Message-ID: <5508.c68379209@nixpkgs.nixlore.dev>
In-Reply-To: <5508@nixpkgs.nixlore.dev>
References: <5508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5508#issuecomment-68379209
X-GitHub-Login: robberer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, journal has a bit of more information:

`kernel: VirtualBox[27567]: segfault at 0 ip 00007f2234d740df sp 00007fff516f5840 error 4 in libkio.so.5.12.4[7f2234b93000+2a3000]`

If my nixos-rebuild is done I will try a reboot to get rid off any kde processes.
