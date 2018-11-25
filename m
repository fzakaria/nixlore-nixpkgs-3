From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove confuse (duplicate) and pommed (obsolete)
Date: Sun, 25 Nov 2018 18:20:53 +0000
Message-ID: <51036.c441460897@nixpkgs.nixlore.dev>
In-Reply-To: <51036@nixpkgs.nixlore.dev>
References: <51036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51036#issuecomment-441460897
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51036&attempt_id=96a957d6-e1bd-4762-ace8-1669a5cf7aeb)

Attempted: tilda, i3status, libftdi1, pommed_light

Partial log (click to expand)
```
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/clg6npj6xpdcba2zi4gx7n0aili96dzc-libftdi1-1.4/lib  /nix/store/clg6npj6xpdcba2zi4gx7n0aili96dzc-libftdi1-1.4/lib64  /nix/store/clg6npj6xpdcba2zi4gx7n0aili96dzc-libftdi1-1.4/bin
patching script interpreter paths in /nix/store/clg6npj6xpdcba2zi4gx7n0aili96dzc-libftdi1-1.4
/nix/store/clg6npj6xpdcba2zi4gx7n0aili96dzc-libftdi1-1.4/bin/libftdi1-config: interpreter directive changed from "/bin/sh" to "/nix/store/n2hjbpkf4c0m48945ivxs3lmsczzw2rg-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/clg6npj6xpdcba2zi4gx7n0aili96dzc-libftdi1-1.4...
moving /nix/store/clg6npj6xpdcba2zi4gx7n0aili96dzc-libftdi1-1.4/lib64/* to /nix/store/clg6npj6xpdcba2zi4gx7n0aili96dzc-libftdi1-1.4/lib
/nix/store/l19c28q647l2n4wh1bmk5b8v7a2f1fj9-tilda-1.4.1
/nix/store/fzqvn8wk51yicrwrjawsimxvxgamkd1x-i3status-2.12
/nix/store/clg6npj6xpdcba2zi4gx7n0aili96dzc-libftdi1-1.4
/nix/store/j66lhzxgbwkg8nbcnyhnwz3nqpi9122k-pommed-light-1.51lw
```
