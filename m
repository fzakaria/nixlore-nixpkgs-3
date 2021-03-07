From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fonts.fontconfig.defaultFonts.emoji` does not work for some fonts
Date: Sun, 07 Mar 2021 00:45:44 +0000
Message-ID: <86713.c792133582@nixpkgs.nixlore.dev>
In-Reply-To: <86713@nixpkgs.nixlore.dev>
References: <86713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86713#issuecomment-792133582
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Only fonts that fontconfig knows as emoji fonts can be used: https://gitlab.freedesktop.org/fontconfig/fontconfig/-/blob/d263d4075ea90f7a296c4d65e69eea504906689e/conf.d/60-generic.conf#L25-47~~

https://github.com/NixOS/nixpkgs/blob/12755505866f5c593d9fcb8b8e92c82557819152/nixos/modules/config/fonts/fontconfig.nix#L338-L342
