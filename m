From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A way to build updated VMs for other distros
Date: Wed, 03 Feb 2016 21:41:28 +0000
Message-ID: <12807.c179484997@nixpkgs.nixlore.dev>
In-Reply-To: <12807@nixpkgs.nixlore.dev>
References: <12807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12807#issuecomment-179484997
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But then it isn't deterministic, and won't work inside chroot builds

> On Feb 3, 2016, at 16:05, Tony notifications@github.com wrote:
> 
> rpm supports chroot installs - I guess debian (dpkg?) does too. Mount the image rw, chroot into it, run a software update, unmount the image and rename it. Maybe...
> 
> ―
> Reply to this email directly or view it on GitHub.
