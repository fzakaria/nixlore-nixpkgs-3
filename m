From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] avr: use new cross compilation infrastructure
Date: Wed, 17 Oct 2018 04:39:52 +0000
Message-ID: <48286.c430487135@nixpkgs.nixlore.dev>
In-Reply-To: <48286@nixpkgs.nixlore.dev>
References: <48286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48286#issuecomment-430487135
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48286&attempt_id=48dbb849-06ea-4880-88aa-982fcc2e63e1)

Attempted: gcc, stdenv

The following builds were skipped because they don't evaluate on x86_64-darwin: avrdudess

Partial log (click to expand)
```
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


/nix/store/10n6qiaz1piz0gsh05x5i062cscrwi6f-gcc-wrapper-7.3.0
/nix/store/7l83571b34mmbr1zkxa596vw2wdqxxnh-stdenv-darwin
```
