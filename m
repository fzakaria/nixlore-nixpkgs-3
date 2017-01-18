From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xf86-video-intel: release is very old and possibly incompatible with current kernel; consider building from git?
Date: Wed, 18 Jan 2017 12:59:23 +0000
Message-ID: <21953.c273468956@nixpkgs.nixlore.dev>
In-Reply-To: <21953@nixpkgs.nixlore.dev>
References: <21953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21953#issuecomment-273468956
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We currently do have all mesa drivers in a single store path, but explicit naming what you want still might be significant: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/xserver.nix#L609 (I don't know if it is in practice)
