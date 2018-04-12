From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinentry_mac: enable xcbuild on darwin
Date: Thu, 12 Apr 2018 22:31:26 +0000
Message-ID: <38876.c380964217@nixpkgs.nixlore.dev>
In-Reply-To: <38876@nixpkgs.nixlore.dev>
References: <38876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38876#issuecomment-380964217
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38876&attempt_id=112ecf1e-ffcc-4d0c-921e-58c38dff1d09)

Attempted: gnupg

Partial log (click to expand)
```
make[1]: Leaving directory '/private/tmp/nix-build-gnupg-2.2.5.drv-0/gnupg-2.2.5'
post-installation fixup
gzipping man pages under /nix/store/174zbf3xqm7l5lwrsvg2m5zy1iri3966-gnupg-2.2.5/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/174zbf3xqm7l5lwrsvg2m5zy1iri3966-gnupg-2.2.5/lib  /nix/store/174zbf3xqm7l5lwrsvg2m5zy1iri3966-gnupg-2.2.5/libexec  /nix/store/174zbf3xqm7l5lwrsvg2m5zy1iri3966-gnupg-2.2.5/bin  /nix/store/174zbf3xqm7l5lwrsvg2m5zy1iri3966-gnupg-2.2.5/sbin
patching script interpreter paths in /nix/store/174zbf3xqm7l5lwrsvg2m5zy1iri3966-gnupg-2.2.5
/nix/store/174zbf3xqm7l5lwrsvg2m5zy1iri3966-gnupg-2.2.5/sbin/applygnupgdefaults: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/174zbf3xqm7l5lwrsvg2m5zy1iri3966-gnupg-2.2.5/sbin/addgnupghome: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
moving /nix/store/174zbf3xqm7l5lwrsvg2m5zy1iri3966-gnupg-2.2.5/sbin/* to /nix/store/174zbf3xqm7l5lwrsvg2m5zy1iri3966-gnupg-2.2.5/bin
/nix/store/174zbf3xqm7l5lwrsvg2m5zy1iri3966-gnupg-2.2.5
```
