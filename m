From: "isovector" <isovector@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Refresh the font cache after a `nixos-rebuild switch`
Date: Thu, 04 Jul 2024 16:19:54 +0000
Message-ID: <57780.c2209306169@nixpkgs.nixlore.dev>
In-Reply-To: <57780@nixpkgs.nixlore.dev>
References: <57780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57780#issuecomment-2209306169
X-GitHub-Login: isovector
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just hit this as well, but the `fc-cache -rf` fix doesn't seem to work for me. The font in particular is [`source-code-pro`](https://github.com/NixOS/nixpkgs/blob/nixos-24.05/pkgs/data/fonts/source-code-pro/default.nix)
