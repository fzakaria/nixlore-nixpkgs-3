From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MOC: (81!) Resampling not supported!
Date: Sun, 22 Nov 2015 15:12:28 +0000
Message-ID: <11169.c158765736@nixpkgs.nixlore.dev>
In-Reply-To: <11169@nixpkgs.nixlore.dev>
References: <11169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11169#issuecomment-158765736
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Pitometsu frequently, you will have configure options which are expecting the path to be given as argument, so you might have to specify  `--with-samplerate=${libsamplerate}` or something similar.

If you need to, you can investigate with either the `nix-shell` or `nix-build -K`.
