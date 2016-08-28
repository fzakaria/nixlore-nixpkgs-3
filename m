From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc can't be built on darwin
Date: Sun, 28 Aug 2016 17:03:10 +0000
Message-ID: <18048.c242985900@nixpkgs.nixlore.dev>
In-Reply-To: <18048@nixpkgs.nixlore.dev>
References: <18048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18048#issuecomment-242985900
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat thanks, that work!

I used `command-not-found` to find the package that has the `iconv` binary:

```
command-not-found iconv
The program ‘iconv’ is currently not installed. It is provided by
several packages. You can install it by typing one of the following:
  nix-env -iA nixos.glibc
  nix-env -iA nixos.glibc_multi
```
