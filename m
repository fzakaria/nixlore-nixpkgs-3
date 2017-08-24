From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xmonad-with-packages broken by enableSeparateDocOutput
Date: Thu, 24 Aug 2017 00:27:37 +0000
Message-ID: <27982.c324498690@nixpkgs.nixlore.dev>
In-Reply-To: <27982@nixpkgs.nixlore.dev>
References: <27982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27982#issuecomment-324498690
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Happens to me to on NixOS too. I follow the nixos-unstable channel.

```
Use of uninitialized value $stat2 in numeric ne (!=) at /nix/store/9g4wc31j7a2xp22xpgwr0qssfxahxdzl-builder.pl line 74.
Use of uninitialized value $stat1 in numeric ne (!=) at /nix/store/9g4wc31j7a2xp22xpgwr0qssfxahxdzl-builder.pl line 74.
collision between `/nix/store/5w4m6vf5lawhbhfrgv6b55gg5kcpczcs-xmonad-with-packages/share/man' and `'
```
