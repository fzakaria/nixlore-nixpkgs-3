From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support setting PWD in systemd scripts
Date: Thu, 20 Aug 2015 00:44:26 +0000
Message-ID: <2925.c132838351@nixpkgs.nixlore.dev>
In-Reply-To: <2925@nixpkgs.nixlore.dev>
References: <2925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2925#issuecomment-132838351
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WorkingDirectory is in [systemd's documentation](http://www.freedesktop.org/software/systemd/man/systemd.exec.html#WorkingDirectory=). serviceConfig is not really documented anywhere, but easy enough to find: https://github.com/NixOS/nixpkgs/blob/5d02c02a9bfd6912e4e0f700b1b35e76d1d6bd3f/nixos/modules/system/boot/systemd.nix#L293

So maybe this can be closed?
