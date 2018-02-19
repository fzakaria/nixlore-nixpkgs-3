From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rock64 SD image support
Date: Mon, 19 Feb 2018 05:10:47 +0000
Message-ID: <35166.c366590321@nixpkgs.nixlore.dev>
In-Reply-To: <35166@nixpkgs.nixlore.dev>
References: <35166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35166#issuecomment-366590321
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, part of the problem is that I wasn't specifying `rockchip_linux_defconfig`, though I'm not sure if that's sufficient to get past the compilation errors. I'll run another build and see if I, perhaps, need to black list some of the modules that `pkgs/os-specific/linux/kernel/generate-config.pl` automatically attempts to build.
