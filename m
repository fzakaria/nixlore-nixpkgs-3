From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] meson: enable auto_features by default
Date: Mon, 24 Jun 2019 03:18:13 +0000
Message-ID: <63493.c504841913@nixpkgs.nixlore.dev>
In-Reply-To: <63493@nixpkgs.nixlore.dev>
References: <63493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63493#issuecomment-504841913
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failures are fewer than I expected. Perhaps more will show up once we fix the libs.

* gnome-desktop: https://hydra.nixos.org/build/95237863/nixlog/1
* tracker-miners: https://hydra.nixos.org/build/95223638/nixlog/1 (probably fixed by https://github.com/NixOS/nixpkgs/pull/63491)
* girara: https://hydra.nixos.org/build/95199057/nixlog/1
* grim: https://hydra.nixos.org/build/95187039/nixlog/1
* wlroots: https://hydra.nixos.org/build/95199400/nixlog/1
* ncmpc: https://hydra.nixos.org/build/95196982/nixlog/1
