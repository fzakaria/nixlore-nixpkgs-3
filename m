From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xserver: replace XKB_BINDIR with compile time option
Date: Mon, 03 Oct 2016 14:08:34 +0000
Message-ID: <19196.c251115232@nixpkgs.nixlore.dev>
In-Reply-To: <19196@nixpkgs.nixlore.dev>
References: <19196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19196#issuecomment-251115232
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch in itself looks good to me, but if `gdm` doesn't inherit the environment, then presumably it will also lack the other environment variables that we pass to the X server? (`LD_LIBRARY_PATH`, `XORG_DRI_DRIVER_PATH`)
