From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux 4.14 breakage tracking issue
Date: Thu, 30 Nov 2017 05:01:37 +0000
Message-ID: <31640.c348083241@nixpkgs.nixlore.dev>
In-Reply-To: <31640@nixpkgs.nixlore.dev>
References: <31640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31640#issuecomment-348083241
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the ArchLinux [package for NVIDIA 304.137](https://www.archlinux.org/packages/testing/x86_64/nvidia-304xx-dkms/), it can be seen that they use the same [patch](https://git.archlinux.org/svntogit/packages.git/plain/trunk/kernel-4.14.patch?id=358230cfd4897f5bea20b9274488ee51834a4e7d) for 304 as for 340.
