From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages: 4.19 -> 5.4
Date: Wed, 29 Jan 2020 01:53:26 +0000
Message-ID: <78713.c579556840@nixpkgs.nixlore.dev>
In-Reply-To: <78713@nixpkgs.nixlore.dev>
References: <78713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78713#issuecomment-579556840
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another guy with iGPU issues with 5.4. Managed to regain a suitable system by disabling `picom` and while I still get rcs0 hangs sometimes, they all managed to be recovered. But yeah, 5.4 isn't in a really ideal spot for 5.4. 

Doesn't look like it'll be fixed in 5.4 currently though. Here's my sources,
https://bbs.archlinux.org/viewtopic.php?id=250765
https://gitlab.freedesktop.org/drm/intel/issues/673
