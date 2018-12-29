From: "milnet2" <milnet2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 Support
Date: Sat, 29 Dec 2018 19:27:48 +0000
Message-ID: <22014.c450514574@nixpkgs.nixlore.dev>
In-Reply-To: <22014@nixpkgs.nixlore.dev>
References: <22014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22014#issuecomment-450514574
X-GitHub-Login: milnet2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue as @bkchr. After downgrading to  `boot.kernelPackages = pkgs.pkgs.linuxPackages_4_18;` seems to work again.
