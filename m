From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installer tests fail with random errors
Date: Mon, 20 Feb 2017 18:22:04 +0000
Message-ID: <23020.c281149644@nixpkgs.nixlore.dev>
In-Reply-To: <23020@nixpkgs.nixlore.dev>
References: <23020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23020#issuecomment-281149644
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a crazy idea to parse error message from `nixos-install` and read all mentioned files to standard input. Will try this when get from work.

EDIT: and as a bonus, another error message:
```
machine# building the system configuration...
machine# error: infinite recursion encountered, at /tmp/root/nix/store/jc428ffk2irqf6nayhcqcv0rkllpzpd9-nixos-17.03.git.e19c54c/nixos/pkgs/development/libraries/libpng/default.nix:3:8
```
