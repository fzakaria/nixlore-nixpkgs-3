From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build riscv qemu port
Date: Fri, 13 Apr 2018 15:01:25 +0000
Message-ID: <35087.c381163642@nixpkgs.nixlore.dev>
In-Reply-To: <35087@nixpkgs.nixlore.dev>
References: <35087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35087#issuecomment-381163642
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a work around, you can do `nix-env -iA nixos.qemu` to upgrade, until the channels update with my fix.
