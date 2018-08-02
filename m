From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia Driver Failure on GeForce GTX 1050 Ti
Date: Thu, 02 Aug 2018 00:14:01 +0000
Message-ID: <44284.c409764824@nixpkgs.nixlore.dev>
In-Reply-To: <44284@nixpkgs.nixlore.dev>
References: <44284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44284#issuecomment-409764824
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't specifically know the kernel versions since I only ever used `boot.kernelPackages = pkgs.linuxPackages_latest` and `kernelPackages = pkgs.linuxPackages_testing` (for 4.18.0-rc7) for my 9570. I think when I tried the default kernelPackages in the beginning I never got it to successfully boot until  I added the `i915.alpha_support` kernel param but then switched to latest since it was easier to work with. As the kernel versions I have tested it on, looking at my git history it should be around >4.17.6 excluding 4.18.0+.
