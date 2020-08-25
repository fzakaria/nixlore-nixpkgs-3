From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve device-tree overlay support
Date: Tue, 25 Aug 2020 05:18:25 +0000
Message-ID: <79370.c679686254@nixpkgs.nixlore.dev>
In-Reply-To: <79370@nixpkgs.nixlore.dev>
References: <79370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79370#issuecomment-679686254
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @Infinisil for being prompt to help. TBH I haven't ran a `nix-build` command yet since I had some trouble understanding the rewrite of the `overlays`  option. Now I do understand it (mostly), but I figured out that in order to build such an SD image with my x86_64 machine, I would need to setup a qemu builder and I haven't got there yet. This, plus the fact that I just bought a new Laptop, and I'd like to use it + my previous computer as nix builders and there's lots of other changes to these machines' configurations, has delayed my progress with this task. But I sure hope to reach there on the next few days and I'll report here if I experience any issues. Thanks again. 

1 detail that's still missing for me from this PR, is: How to add parameters to an overlay such as explained here:

https://github.com/raspberrypi/firmware/blob/031e8d26610874cc43a5726cb07feef15c919052/boot/overlays/README#L440-L458
