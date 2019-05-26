From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11_legacy390: use patches from archlinux
Date: Sun, 26 May 2019 09:06:59 +0000
Message-ID: <62064.c495982346@nixpkgs.nixlore.dev>
In-Reply-To: <62064@nixpkgs.nixlore.dev>
References: <62064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62064#issuecomment-495982346
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe `-I nixpkgs=https://github.com/flokli/nixpkgs/archive/linuxPackages.nvidia_x11_legacy390.tar.gz`

But as I said, this will switch the system to unstable (until next rebuild-switch), so manually cherry-picking might be more suitable.
