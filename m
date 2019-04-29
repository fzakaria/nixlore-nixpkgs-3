From: "lodi" <lodi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: modprobe vboxsf breaks boot
Date: Mon, 29 Apr 2019 21:57:18 +0000
Message-ID: <58127.c487758618@nixpkgs.nixlore.dev>
In-Reply-To: <58127@nixpkgs.nixlore.dev>
References: <58127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58127#issuecomment-487758618
X-GitHub-Login: lodi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having the exact same issue:
  * windows host (Win7 and Win10 as host OS)
  * virtualbox versions 5.2.18, 5.2.28, and 6.0.6.
  * ext4 filesystem on the guest.  

jtojnar's kernel patch [above](https://github.com/NixOS/nixpkgs/issues/58127#issuecomment-475668077) works to resolve the issue, but forces a full kernel recompile.
