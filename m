From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11: fix xorg glx missing lib regression
Date: Tue, 24 Feb 2015 11:22:09 +0000
Message-ID: <6546.c75739553@nixpkgs.nixlore.dev>
In-Reply-To: <6546@nixpkgs.nixlore.dev>
References: <6546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6546#issuecomment-75739553
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nathanielbaxter: I don't understand what's the problem. I do have `lib/xorg/modules/extensions/libglx.so.346.35`, and my `/var/log/X.0.log` reports successful loading of the glx module.
