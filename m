From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix-env -iA nixos.pinentry_qt5` installs `pinentry` instead of pinentry_qt5
Date: Tue, 21 Apr 2020 20:01:57 +0000
Message-ID: <85712.c617383807@nixpkgs.nixlore.dev>
In-Reply-To: <85712@nixpkgs.nixlore.dev>
References: <85712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85712#issuecomment-617383807
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You shouldn't need to nix-env this on nixos. 
See https://nixos.org/nixos/options.html#programs.gnupg.agent.pinentryflavor and the `programs.gnupg.agent.enable`? And second bullet of https://nixos.org/nixos/manual/release-notes.html#sec-release-20.03-incompatibilities
