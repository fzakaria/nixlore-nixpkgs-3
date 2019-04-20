From: "shatsky" <shatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot install OVMF with SeaBIOS CSM
Date: Sat, 20 Apr 2019 13:20:08 +0000
Message-ID: <59881.c485117967@nixpkgs.nixlore.dev>
In-Reply-To: <59881@nixpkgs.nixlore.dev>
References: <59881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59881#issuecomment-485117967
X-GitHub-Login: shatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`:b OVMF.override { seabios = seabios; }` in nix-repl produces new "fd" and "out" outputs with new build hashes, but I can't confirm there's an image with CSM, I couldn't get it to boot from a floppy image.
