From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xorg package set does not allow proper overriding of its elements
Date: Wed, 26 Apr 2017 09:16:36 +0000
Message-ID: <11944.c297312198@nixpkgs.nixlore.dev>
In-Reply-To: <11944@nixpkgs.nixlore.dev>
References: <11944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11944#issuecomment-297312198
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to change the maximum number of input devices in xorg-server. All submodules needs to be recompiled, because it is an definition in misc.h, which is included by input plugins.
Currently the only way to make this possible is patching nixpkgs, which I really do not want to do.

I recommend to re-open this issue, to make this situation more visible.
