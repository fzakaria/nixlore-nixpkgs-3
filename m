From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild fails, when xserver.videoDrivers is set to [ "amdgpu-pro" ]
Date: Sun, 17 May 2020 02:37:14 +0000
Message-ID: <78031.c629733815@nixpkgs.nixlore.dev>
In-Reply-To: <78031@nixpkgs.nixlore.dev>
References: <78031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78031#issuecomment-629733815
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I didn't look up the versions at that point, since I find it is quite cumbersome to find the kernel being used in the distribution (maybe I just look in the wrong places?).

You can find versions of ubuntu packages here: https://packages.ubuntu.com/bionic/kernel-image

I also found this page: https://ubuntu.com/kernel/lifecycle

Here are also information: https://en.wikipedia.org/wiki/Ubuntu_version_history#Ubuntu_18.04_LTS_(Bionic_Beaver)

So the initial release of Ubuntu 18.04 seem to has kernel 4.15 and later had 5.3.

>I use rocm, which I use for at the moment to get OpenCL.

OpenCL works with amdgpu in this PR: https://github.com/NixOS/nixpkgs/issues/87990
