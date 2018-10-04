From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Wine update
Date: Thu, 04 Oct 2018 20:02:02 +0000
Message-ID: <47879.c427150585@nixpkgs.nixlore.dev>
In-Reply-To: <47879@nixpkgs.nixlore.dev>
References: <47879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47879#issuecomment-427150585
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47879&attempt_id=acb2c887-25e4-488c-b9a3-c0edc88f7d06)

Attempted: wine, wineUnstable

Partial log (click to expand)
```
/nix/store/v5rp6icknfm4m6762cbywyay1v8ddsn7-wine-3.17/bin/msiexec: interpreter directive changed from "/bin/sh" to "/nix/store/nyqbh67x8kbl82dx3sax9kn2y71kd7ib-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/v5rp6icknfm4m6762cbywyay1v8ddsn7-wine-3.17...
cannot find section .dynamic
copying path '/nix/store/n5w26ivs98wd0z002yn3flqpi8qc45mf-gupnp-igd-0.2.5-dev' from 'https://cache.nixos.org'...
warning: unable to download 'https://cache.nixos.org/nar/0dm0i8b3fdpm8aww2dlwj86bcawy39bjlnpz6qnvx2mz22wpxmvv.nar.xz': Stream error in the HTTP/2 framing layer (92); retrying in 337 ms
copying path '/nix/store/4vhwsmifg4fsnnpngzjdn31vwws058d0-libnice-0.1.14' from 'https://cache.nixos.org'...
copying path '/nix/store/nlb8j45l2lys9qsvci0dsbf0b3pz0gxi-gst-plugins-bad-1.14.2' from 'https://cache.nixos.org'...
copying path '/nix/store/7cqywgbakw7g2ckfmhyw0m36acjfaqni-wine-3.0.2' from 'https://cache.nixos.org'...
/nix/store/7cqywgbakw7g2ckfmhyw0m36acjfaqni-wine-3.0.2
/nix/store/v5rp6icknfm4m6762cbywyay1v8ddsn7-wine-3.17
```
