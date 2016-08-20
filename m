From: "jacereda" <jacereda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Portaudio doesn't install pkgconfig file on Darwin
Date: Sat, 20 Aug 2016 12:06:56 +0000
Message-ID: <12264.c241196318@nixpkgs.nixlore.dev>
In-Reply-To: <12264@nixpkgs.nixlore.dev>
References: <12264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12264#issuecomment-241196318
X-GitHub-Login: jacereda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, according to https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/portaudio/default.nix the Darwin version isn't performing a `make install`, so it's skipping the pkgconfig file.
