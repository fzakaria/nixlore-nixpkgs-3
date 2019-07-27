From: "thedavidmeister" <thedavidmeister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: epson es-60W scanner support
Date: Sat, 27 Jul 2019 02:27:42 +0000
Message-ID: <64985.c515644556@nixpkgs.nixlore.dev>
In-Reply-To: <64985@nixpkgs.nixlore.dev>
References: <64985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64985#issuecomment-515644556
X-GitHub-Login: thedavidmeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien dumb question, how do i test this?

```
[thedavidmeister@nixos:~]$ sudo nix-channel --add https://github.com/symphorien/nixpkgs/tarball/511ca4e49791f085240cf06274a2384812378e38 511ca4e49791f085240cf06274a2384812378e38

[thedavidmeister@nixos:~]$ sudo nix-channel --list
511ca4e49791f085240cf06274a2384812378e38 https://github.com/symphorien/nixpkgs/tarball/511ca4e49791f085240cf06274a2384812378e38
nixos https://nixos.org/channels/nixos-unstable
nixpkgs https://nixos.org/channels/nixpkgs-unstable

[thedavidmeister@nixos:~]$ sudo nix-channel --update 511ca4e49791f085240cf06274a2384812378e38
error: unable to download 'https://codeload.github.com/symphorien/nixpkgs/legacy.tar.gz/511ca4e49791f085240cf06274a2384812378e38/nixexprs.tar.bz2': HTTP error 404
```
