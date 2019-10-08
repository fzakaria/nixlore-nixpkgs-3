From: "mogria" <mogria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: RTL8812BU wireless driver
Date: Tue, 08 Oct 2019 22:47:11 +0000
Message-ID: <70408.c539735548@nixpkgs.nixlore.dev>
In-Reply-To: <70408@nixpkgs.nixlore.dev>
References: <70408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70408#issuecomment-539735548
X-GitHub-Login: mogria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maybe this helps: this is a similar driver and may therefore be packaged similarly: https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/rtl8812au/default.nix

Then there are the boot.kernelPackages & boot.kernelModules nixos options
