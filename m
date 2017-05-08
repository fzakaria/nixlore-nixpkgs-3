From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] display-manager: systemd-udev-settle serves no purpose, boot 10% faster
Date: Mon, 08 May 2017 09:51:00 +0000
Message-ID: <25311.c299823419@nixpkgs.nixlore.dev>
In-Reply-To: <25311@nixpkgs.nixlore.dev>
References: <25311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25311#issuecomment-299823419
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. I tried doing "reproduce locally" and the test failed (the kde4 test).
2. I also did ```nix-build nixos/tests/{plasma5,sddm,xfce}.nix``` locally and it succeeded every time.

So whatever was causing the kde4 test to fail, doesn't seem to be affecting the other DEs.
