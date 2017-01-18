From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xf86-video-intel: release is very old and possibly incompatible with current kernel; consider building from git?
Date: Wed, 18 Jan 2017 12:39:21 +0000
Message-ID: <21953.c273465012@nixpkgs.nixlore.dev>
In-Reply-To: <21953@nixpkgs.nixlore.dev>
References: <21953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21953#issuecomment-273465012
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat will the driver be selected by the `nixos-generate-config`? Otherwise it is just a matter of documentation. I think we could stick to the same git revision, archlinux does: https://www.archlinux.org/packages/extra/i686/xf86-video-intel/
Their user base is larger and they are up to date most of the time without applying too much patches.
