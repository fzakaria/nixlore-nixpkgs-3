From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nouveau loaded with nvidia
Date: Tue, 17 Sep 2019 06:02:39 +0000
Message-ID: <29514.c532072865@nixpkgs.nixlore.dev>
In-Reply-To: <29514@nixpkgs.nixlore.dev>
References: <29514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29514#issuecomment-532072865
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that setup finally worked for me, too, albeit with the latest nvidia driver rather than the legacy one. :-)

BTW, does the original problem you reported in this PR still exist? I can set

> extraModulePackages = [ config.boot.kernelPackages.nvidia_x11 ];

and it works just fine on the current `nixos-unstable`.
