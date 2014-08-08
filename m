From: "ibeex" <ibeex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sox fails on x86_64-darwin
Date: Fri, 08 Aug 2014 13:17:46 +0000
Message-ID: <3493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3493
X-GitHub-Login: ibeex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nix-env -i sox-14.4.1
> installing `sox-14.4.1'
> error: the package ‘alsa-lib-1.0.27.2’ in ‘/nix/store/pp997g8y4plxnl7295a6galvkjb155gz-nixpkgs-14.10pre46147.e57249a/nixpkgs/pkgs/os-specific/linux/alsa-lib/default.nix:48’ is not supported on ‘x86_64-darwin’

I can see in sox package source that alsa is optional, but I can't find option to disable it, or should it be disabled automatically on osx since it is not supported ?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3493
