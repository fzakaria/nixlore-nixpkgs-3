From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A way to build updated VMs for other distros
Date: Wed, 03 Feb 2016 21:05:31 +0000
Message-ID: <12807.c179466624@nixpkgs.nixlore.dev>
In-Reply-To: <12807@nixpkgs.nixlore.dev>
References: <12807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12807#issuecomment-179466624
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rpm supports chroot installs - I guess debian (dpkg?) does too. Mount the image rw, chroot into it, run a software update, unmount the image and rename it. Maybe...
