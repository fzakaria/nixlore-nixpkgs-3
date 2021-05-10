From: "necrophcodr" <necrophcodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Mon, 10 May 2021 10:31:45 +0000
Message-ID: <63720.c836528998@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-836528998
X-GitHub-Login: necrophcodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears to still be broken. Booting the latest image from Hydra ( https://hydra.nixos.org/build/142828023 ) results in the image being unable to find /nix/.../init, and failing to continue booting from there.
