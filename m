From: "olejorgenb" <olejorgenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zeal does not work
Date: Sat, 03 Jun 2017 09:55:04 +0000
Message-ID: <20368.c305964968@nixpkgs.nixlore.dev>
In-Reply-To: <20368@nixpkgs.nixlore.dev>
References: <20368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20368#issuecomment-305964968
X-GitHub-Login: olejorgenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flosse https://github.com/NixOS/nixpkgs/blob/eedc0f0a78f807f9dafadf14b5ed944e0239bca2/nixos/modules/programs/qt5ct.nix#L27 indicates that simply setting `config.programs.qt5ct.enable` to true should work. (might not be available in all channels though)

You can also set `environment.variables.QT_QPA_PLATFORMTHEME="qt5ct";` directly in configuration.nix.
