From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Musl dynamic linked binary use glibc dynamic linker (not musl)
Date: Sun, 04 Nov 2018 13:22:23 +0000
Message-ID: <25178.c435669178@nixpkgs.nixlore.dev>
In-Reply-To: <25178@nixpkgs.nixlore.dev>
References: <25178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25178#issuecomment-435669178
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's because `-p {pkgs}` is just templating `stdenv.mkDerivation { buildInputs = [ pkgs ... ]; }`
