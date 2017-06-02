From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Warnings about uninitialized variables during GRUB install
Date: Fri, 02 Jun 2017 12:23:17 +0000
Message-ID: <8876.c305771030@nixpkgs.nixlore.dev>
In-Reply-To: <8876@nixpkgs.nixlore.dev>
References: <8876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8876#issuecomment-305771030
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just updated 17.03, and got 2 of these warnings:
```
Use of uninitialized value in numeric comparison (<=>) at /nix/store/w6mb7x0kngq9wmgl0bscfghf32ry6wa6-install-grub.pl line 405.
Use of uninitialized value in concatenation (.) or string at /nix/store/w6mb7x0kngq9wmgl0bscfghf32ry6wa6-install-grub.pl line 420.
```
nixos-version: ``17.03.1247.05126bc850 (Gorilla)``
