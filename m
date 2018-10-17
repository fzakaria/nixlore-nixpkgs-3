From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] avr: use new cross compilation infrastructure
Date: Wed, 17 Oct 2018 03:44:00 +0000
Message-ID: <48286.c430479294@nixpkgs.nixlore.dev>
In-Reply-To: <48286@nixpkgs.nixlore.dev>
References: <48286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48286#issuecomment-430479294
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48286&attempt_id=d928476a-5f63-4eb8-9883-a839bd95b34c)

Attempted: gcc, stdenv

The following builds were skipped because they don't evaluate on aarch64-linux: avrdudess

Partial log (click to expand)
```
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


/nix/store/klgxdd526njckk7cq8j1pxakb2p6wv70-gcc-wrapper-7.3.0
/nix/store/m6llsl31vkhkhxfy055m44444nz9s9ki-stdenv-linux
```
