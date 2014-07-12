From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recent tests failure due to X server not starting
Date: Sat, 12 Jul 2014 22:47:16 +0000
Message-ID: <3214.c48826142@nixpkgs.nixlore.dev>
In-Reply-To: <3214@nixpkgs.nixlore.dev>
References: <3214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3214#issuecomment-48826142
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

May be related: https://bugs.archlinux.org/task/26407 . Also this commit: http://cgit.freedesktop.org/xorg/driver/xf86-video-vesa/commit/?id=b1f7f190f9d4f2ab63d3e9ade3e7e04bb4b1f89f

Tried adding `boot.kernelParams = [ "nomodeset" ];` without success.
