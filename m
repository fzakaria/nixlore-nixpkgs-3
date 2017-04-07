From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia, Bumblebee, Hybrid Graphics, Nothing Working on NixOS 17.03
Date: Fri, 07 Apr 2017 22:33:35 +0000
Message-ID: <24711.c292667640@nixpkgs.nixlore.dev>
In-Reply-To: <24711@nixpkgs.nixlore.dev>
References: <24711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24711#issuecomment-292667640
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c 
My configuration.nix currently has
`boot.extraModprobeConfig = "install nouveau /run/current-system/sw/bin/false";`

So I hope not. But let me check...

lsmod has nothing. Double checked using lsmod | grep "nouveau", lsmod | grep nouveau, and I looked through it.

/var/log/X.0.log has nothing about nouveau either. 

But again, I currently don't have anything about nvidia enabled.

Thanks for helping me solve this problem.
