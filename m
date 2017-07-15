From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install --max-jobs 16 --cores 16 downloads sequentially
Date: Sat, 15 Jul 2017 16:39:39 +0000
Message-ID: <27400.c315546056@nixpkgs.nixlore.dev>
In-Reply-To: <27400@nixpkgs.nixlore.dev>
References: <27400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27400#issuecomment-315546056
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hope I got the right cmdline, this is with nixos-install invoked from a live system. Of course this invocation wasn’t downloading anything and simply copied the texlive from my system nix store.

```
/nix/store/wb34dgkpmnssjkq7yj4qbjqxpnapq0lw-bash-4.4-p12/bin/bash/nix/store/s6nv2hi8301p40i65k7xx39kwr2abxy1-nixos-prepare-root/bin/nixos-prepare-root/tmp/foo//nix/store/mpv4wfg0801mak69b403qjdyd65g2qyw-nixos-17.09pre110213.01c3847b9c/nix/store/vga9jp51v1qzddxdny4f2wl3kpbpvj5v-nixos-system-nixos-17.09pre110213.01c3847b9c/nix/store/2nyxh4xrqkf9mwfx18yv3igfcy991sv2-closure/nix/store/naq205cmmknmny1nfqamv22lrcgfvclp-closure/tmp/tmp.0TCYv7xtMj/channel.closure
```
