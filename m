From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Default fonts configuration not working
Date: Thu, 09 Jun 2016 14:01:46 +0000
Message-ID: <16026.c224903694@nixpkgs.nixlore.dev>
In-Reply-To: <16026@nixpkgs.nixlore.dev>
References: <16026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16026#issuecomment-224903694
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

``` shell
$ FC_DEBUG=1024 fc-match monospace
FC_DEBUG=1024
    Loading config file /etc/fonts/2.11/fonts.conf
    Scanning config dir /nix/store/s7ik4lhwl0r8kx83x9gly2bb8h52z8r9-fontconfig-2.11.1/etc/fonts/conf.d
    Loading config file /nix/store/s7ik4lhwl0r8kx83x9gly2bb8h52z8r9-fontconfig-2.11.1/etc/fonts/conf.d/10-scale-bitmap-fonts.conf
    Loading config file /nix/store/s7ik4lhwl0r8kx83x9gly2bb8h52z8r9-fontconfig-2.11.1/etc/fonts/conf.d/20-unhint-small-vera.conf
    Loading config file /nix/store/s7ik4lhwl0r8kx83x9gly2bb8h52z8r9-fontconfig-2.11.1/etc/fonts/conf.d/30-metric-aliases.conf
    Loading config file /nix/store/s7ik4lhwl0r8kx83x9gly2bb8h52z8r9-fontconfig-2.11.1/etc/fonts/conf.d/30-urw-aliases.conf
    Loading config file /nix/store/s7ik4lhwl0r8kx83x9gly2bb8h52z8r9-fontconfig-2.11.1/etc/fonts/conf.d/40-nonlatin.conf
    Loading config file /nix/store/s7ik4lhwl0r8kx83x9gly2bb8h52z8r9-fontconfig-2.11.1/etc/fonts/conf.d/45-latin.conf
    Loading config file /nix/store/s7ik4lhwl0r8kx83x9gly2bb8h52z8r9-fontconfig-2.11.1/etc/fonts/conf.d/49-sansserif.conf
    Loading config file /nix/store/s7ik4lhwl0r8kx83x9gly2bb8h52z8r9-fontconfig-2.11.1/etc/fonts/conf.d/60-latin.conf
    Loading config file /nix/store/s7ik4lhwl0r8kx83x9gly2bb8h52z8r9-fontconfig-2.11.1/etc/fonts/conf.d/65-fonts-persian.conf
    Loading config file /nix/store/s7ik4lhwl0r8kx83x9gly2bb8h52z8r9-fontconfig-2.11.1/etc/fonts/conf.d/65-nonlatin.conf
    Loading config file /nix/store/s7ik4lhwl0r8kx83x9gly2bb8h52z8r9-fontconfig-2.11.1/etc/fonts/conf.d/69-unifont.conf
    Loading config file /nix/store/s7ik4lhwl0r8kx83x9gly2bb8h52z8r9-fontconfig-2.11.1/etc/fonts/conf.d/80-delicious.conf
    Loading config file /nix/store/s7ik4lhwl0r8kx83x9gly2bb8h52z8r9-fontconfig-2.11.1/etc/fonts/conf.d/90-synthetic.conf
    Scanning config dir /etc/fonts/2.11/conf.d
    Loading config file /etc/fonts/2.11/conf.d/00-nixos.conf
    Loading config file /etc/fonts/2.11/conf.d/10-nixos-rendering.conf
    Loading config file /etc/fonts/2.11/conf.d/60-nixos-generic-alias.conf
    Loading config file /etc/fonts/2.11/conf.d/99-user.conf
DejaVuSansMono.ttf: "DejaVu Sans Mono" "Book"
```

It looks normal to me.
