From: "ar1a" <ar1a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: add option enableOnBoot for virtualisation.libvirtd (like virtualisation.docker)
Date: Sun, 10 Mar 2019 13:11:27 +0000
Message-ID: <48910.c471295832@nixpkgs.nixlore.dev>
In-Reply-To: <48910@nixpkgs.nixlore.dev>
References: <48910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48910#issuecomment-471295832
X-GitHub-Login: ar1a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

could possibly be called `startWhenNeeded` like sshd - https://github.com/NixOS/nixpkgs/blob/0bf2d63366cab1b006366831e581d52f5579090d/nixos/modules/services/networking/ssh/sshd.nix#L76-L84
