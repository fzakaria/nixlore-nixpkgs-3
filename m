From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Octave 5.2.0 fails to build after latest update of dependencies: relink 'libinterp/liboctinterp.la' with the above command before installing it
Date: Sat, 02 May 2020 11:28:51 +0000
Message-ID: <86284.c622939024@nixpkgs.nixlore.dev>
In-Reply-To: <86284@nixpkgs.nixlore.dev>
References: <86284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86284#issuecomment-622939024
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar I added that to my `~/.config/nixpkgs/overlays.nix` file and it seems like it did exactly what I wanted, so thanks for that! Now running `nix-build '<nixpkgs>' -A octaveFull --check`, as based on the docs I assume that's what is required here. Will mention the results when it's finished.
