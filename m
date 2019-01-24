From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] llvmPackages: 5 -> 7 on Linux, keep Darwin at 5 until fixed
Date: Thu, 24 Jan 2019 15:10:08 +0000
Message-ID: <49402.c457231151@nixpkgs.nixlore.dev>
In-Reply-To: <49402@nixpkgs.nixlore.dev>
References: <49402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49402#issuecomment-457231151
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can hardly guess the amount of breakage, but I'd hope almost all will be built-time.  It might be worth creating a separate x86_64-linux -only jobset on Hydra just for this, so that these regressions get separated from others.
