From: "jarry9" <jarry9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tor browser can not be download
Date: Sun, 28 May 2017 16:56:04 +0000
Message-ID: <26184.c304526665@nixpkgs.nixlore.dev>
In-Reply-To: <26184@nixpkgs.nixlore.dev>
References: <26184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26184#issuecomment-304526665
X-GitHub-Login: jarry9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm It worked :) Thank you.

Not a problem but only for note: I see a first time a warning when I installed the tor:

installing ‘tor-browser-bundle-bin-6.5.2’
these derivations will be built:
  /nix/store/3s2jssc491lrb1ha2q7rl3xbbbfdj331-torbrowser.desktop.drv
  /nix/store/wxgx2pn7p0xyjbc4vraaai4mc7m14jad-tor-browser-bundle-bin-6.5.2.drv
building path(s) ‘/nix/store/gpqakzscxkq5zix5avw95vijlffgbw7b-torbrowser.desktop’
building path(s) ‘/nix/store/sbx5ha2iajd3lganxn5glnwailasb347-tor-browser-bundle-bin-6.5.2’
/nix/store/sbx5ha2iajd3lganxn5glnwailasb347-tor-browser-bundle-bin-6.5.2/share/tor-browser /tmp/nix-build-tor-browser-bundle-bin-6.5.2.drv-0
warning: working around a Linux kernel bug by creating a hole of 4096 bytes in ‘firefox’
warning: working around a Linux kernel bug by creating a hole of 2109440 bytes in ‘TorBrowser/Tor/tor’
Checking bundled Tor ...
Checking tor-browser wrapper ...
building path(s) ‘/nix/store/dcrq3di5mmnpmrcqm19z7018fyb6lipc-user-environment’
created 6942 symlinks in user environment

And what exactly "nix-prefetch-url" command does? It downloads the file and get hash. Aftre that time if I install a package with "nix-env -i" it uses my URL if the hash matches?
