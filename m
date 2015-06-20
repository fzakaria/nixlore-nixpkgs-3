From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnugrep: fix cross-compilation (buildInputs -> nativeBuildInputs)
Date: Sat, 20 Jun 2015 13:14:29 +0000
Message-ID: <8433.c113767545@nixpkgs.nixlore.dev>
In-Reply-To: <8433@nixpkgs.nixlore.dev>
References: <8433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8433#issuecomment-113767545
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess it's just that nobody's tried to recompile the bootstrap tools before. Normally there's no need to do it, since the prebuilt tarball of the tools is used: https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/linux/bootstrap/armv7l.nix

BTW, @wkennington has a PR to refactor the cross-build scripts, it has some other fixes to the bootstrap tools builder as well: https://github.com/NixOS/nixpkgs/pull/8081
