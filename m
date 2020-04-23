From: "aggarwalanubhav" <aggarwalanubhav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Autogen seems to be broken now
Date: Thu, 23 Apr 2020 07:56:45 +0000
Message-ID: <24069.c618243819@nixpkgs.nixlore.dev>
In-Reply-To: <24069@nixpkgs.nixlore.dev>
References: <24069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24069#issuecomment-618243819
X-GitHub-Login: aggarwalanubhav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## Issue description
> Says guile development packages not found
>
> ### Steps to reproduce
> nox-review pr 24067 and others that need autogen
>
> ## Technical details
> checking pkg-config is at least version 0.9.0... yes
> configure: checking for guile 2.0
> configure: checking for guile 1.8
> configure: error:
> No Guile development packages were found.
>
> Please verify that you have Guile installed. If you installed Guile
> from a binary distribution, please verify that you have also installed
> the development packages. If you installed it yourself, you might need
> to adjust your PKG_CONFIG_PATH; see the pkg-config man page for more.
>
> builder for ‘/nix/store/djcjs536mxjkabkm8dyha2fh8g6c4y4m-autogen-5.18.7.drv’ failed with exit code 1
>
> * System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
> * Nix version: (run `nix-env --version`)
> * Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

I get the same error in mac os Catalina 10.15.4. How do I resolve this issue?
