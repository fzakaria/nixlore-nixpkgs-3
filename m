From: "lancelet" <lancelet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs25Macport does not register as an OS X app on OS X
Date: Sat, 19 Nov 2016 01:05:27 +0000
Message-ID: <20514.c261680933@nixpkgs.nixlore.dev>
In-Reply-To: <20514@nixpkgs.nixlore.dev>
References: <20514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20514#issuecomment-261680933
X-GitHub-Login: lancelet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if I'm doing something "obviously" wrong (I'm a complete Nix newbie), but on my system, the build doesn't seem to produce anything in `~/.nix-profile/Application` at all.

### Steps to reproduce

```
$ nix-env -i emacs-25.1-mac-6.0
replacing old ‘emacs-25.1-mac-6.0’
installing ‘emacs-25.1-mac-6.0’
$ ls ~/.nix-profile
Library      etc          lib          manifest.nix var
bin          include      libexec      share
```

I'm mainly wondering: is this the same for @TikhonJelvis, or is there something I'm missing like a basic configuration flag to enable building Mac app bundles?

### System details
- macOS 10.12.1
- Nix version: nix-env 1.11.4
- Nixpkgs version: 17.03pre95548.8ef3eae
