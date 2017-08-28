From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Hydra Failures for 17.09
Date: Mon, 28 Aug 2017 21:10:26 +0000
Message-ID: <28643.c325482731@nixpkgs.nixlore.dev>
In-Reply-To: <28643@nixpkgs.nixlore.dev>
References: <28643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28643#issuecomment-325482731
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `linuxPackages.rtl8723bs` should be removed. According to hadess/rtl8723bs@3bb1d33ad98c1d77b5e17a1b707e137b35e6d0a5 the driver is now included in the kernel (albeit only for 4.12, maybe we should update and call it broken for != 4.9?)

Edit: I am marking the package broken for 4.12+ and fixing it for 4.9.
