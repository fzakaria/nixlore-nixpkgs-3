From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meta issue about kernel features dependencies
Date: Sat, 26 May 2018 21:53:39 +0000
Message-ID: <41103.c392290431@nixpkgs.nixlore.dev>
In-Reply-To: <41103@nixpkgs.nixlore.dev>
References: <41103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41103#issuecomment-392290431
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does `system.requiredKernelConfig` fit your requirements ? https://github.com/NixOS/nixpkgs/blob/9f7eabcc21e1a2aa1fe834193bbd20b0c1d1208f/nixos/modules/system/boot/kernel.nix#L152-L170
