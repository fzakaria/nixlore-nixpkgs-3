From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add systemd tgtd service
Date: Fri, 06 Apr 2018 07:55:26 +0000
Message-ID: <38012.c379177527@nixpkgs.nixlore.dev>
In-Reply-To: <38012@nixpkgs.nixlore.dev>
References: <38012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38012#issuecomment-379177527
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the service is installed into `$out/etc/systemd/system`, it can be added in a nixos module like that: 
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/plymouth.nix#L86
