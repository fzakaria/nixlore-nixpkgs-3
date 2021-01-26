From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive: `chktex` cannot find its configuration file
Date: Tue, 26 Jan 2021 22:42:14 +0000
Message-ID: <10377.c767875652@nixpkgs.nixlore.dev>
In-Reply-To: <10377@nixpkgs.nixlore.dev>
References: <10377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10377#issuecomment-767875652
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Narice I can't reproduce:
```
# nix-shell -p texlive.combined.scheme-tetex --run ": | chktex -v" -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/9ce1caa63c9c806e705cd0d282a4aa920dce76fd.tar.gz
ChkTeX v1.7.6 - Copyright 1995-96 Jens T. Berger Thielemann.
Compiled with POSIX extended regex support.
No errors printed; No warnings printed; No user suppressed warnings; No line suppressed warnings.
```
