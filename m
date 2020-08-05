From: "plabadens" <plabadens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: utsushi fails to scan with ES-60W
Date: Wed, 05 Aug 2020 17:34:25 +0000
Message-ID: <71070.c669328665@nixpkgs.nixlore.dev>
In-Reply-To: <71070@nixpkgs.nixlore.dev>
References: <71070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71070#issuecomment-669328665
X-GitHub-Login: plabadens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wucke13 After having done some basic testing on my Arch install, the scanner seems to work fine there, using `utsushi` (aka imagescan) version 3.63.0. I originally though this might be because of differences between the community build and the Epson upstream version, but the Arch package is using the Epson sources directly (see https://github.com/archlinux/svntogit-community/blob/packages/imagescan/trunk/PKGBUILD). Therefore #76909 might provide a fix for this issue. Do let me know if I can help out with this.
