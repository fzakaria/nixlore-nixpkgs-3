From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Load ehci_hcd before ohci_hcd and uhci_hcd
Date: Sat, 09 Aug 2014 12:04:06 +0000
Message-ID: <3180.c51684829@nixpkgs.nixlore.dev>
In-Reply-To: <3180@nixpkgs.nixlore.dev>
References: <3180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3180#issuecomment-51684829
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mathnerd314 once #3505 is done/merged you should be able to get this working :). You'd either have to add your modprobe config file to the initrd in `stage-1.nix` as well, or add its lines to `boot.extraModprobeConfig` from `modprobe.nix` or anywhere else appropriate.
