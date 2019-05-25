From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nvidiaLegacy390` doesn't build on latest 19.03
Date: Sat, 25 May 2019 17:39:20 +0000
Message-ID: <62012.c495935722@nixpkgs.nixlore.dev>
In-Reply-To: <62012@nixpkgs.nixlore.dev>
References: <62012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62012#issuecomment-495935722
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the case of nvidia, we need to add patches for more recent kernels.

That's what other Distros do too: https://git.archlinux.org/svntogit/packages.git/tree/trunk?h=packages/nvidia-390xx

In the case of debian, they seem to reside in https://salsa.debian.org/nvidia-team/nvidia-graphics-drivers, but behind a loginwall.

Can you have a look at https://github.com/NixOS/nixpkgs/pull/62064?
