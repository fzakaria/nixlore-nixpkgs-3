From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flexget: 2.14.9 -> 2.14.16
Date: Fri, 24 Aug 2018 17:49:21 +0000
Message-ID: <45594.c415833004@nixpkgs.nixlore.dev>
In-Reply-To: <45594@nixpkgs.nixlore.dev>
References: <45594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45594#issuecomment-415833004
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45594&attempt_id=61b0d57b-99a6-48d2-8a2f-413d5987a3dd)

Attempted: flexget

Partial log (click to expand)
```
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed FlexGet-2.14.16
/private/tmp/nix-build-FlexGet-2.14.16.drv-0/FlexGet-2.14.16
glibPreFixupPhase
post-installation fixup
strip is /nix/store/vvbmqsh5ikrxkiwj71dwfbzcwf4bfav8-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/nj29c2x66nq8f1kz8kvi6zxhda13m7dv-FlexGet-2.14.16/lib  /nix/store/nj29c2x66nq8f1kz8kvi6zxhda13m7dv-FlexGet-2.14.16/bin
patching script interpreter paths in /nix/store/nj29c2x66nq8f1kz8kvi6zxhda13m7dv-FlexGet-2.14.16
wrapping `/nix/store/nj29c2x66nq8f1kz8kvi6zxhda13m7dv-FlexGet-2.14.16/bin/flexget-headless'...
wrapping `/nix/store/nj29c2x66nq8f1kz8kvi6zxhda13m7dv-FlexGet-2.14.16/bin/flexget'...
```
