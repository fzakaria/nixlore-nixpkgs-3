From: "a1russell" <a1russell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fglrx: fix fglrx_dri.so
Date: Mon, 21 Dec 2015 20:16:36 +0000
Message-ID: <11817.c166406881@nixpkgs.nixlore.dev>
In-Reply-To: <11817@nixpkgs.nixlore.dev>
References: <11817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11817#issuecomment-166406881
X-GitHub-Login: a1russell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat No, this doesn't fully fix glxinfo since a new problem happens after the first is fixed. I'm trying the best I can with this PR, but I'm really out of my element, here. Would appreciate any help at all.

I need the proprietary driver so that WebGL will be enabled in Chromium, unfortunately.

Do all the missing files while running `glxinfo` mean that `glxinfo` needs its `LD_LIBRARY_PATH` modified? Somehow that doesn't seem right.
