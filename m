From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 389-ds-base: 1.3.5.17 -> 1.3.5.19
Date: Sat, 26 Aug 2017 06:33:48 +0000
Message-ID: <28432.c325093800@nixpkgs.nixlore.dev>
In-Reply-To: <28432@nixpkgs.nixlore.dev>
References: <28432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28432#issuecomment-325093800
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is `389-ds-base` a valid attribute name for a package?

```
nix-shell --keep-going -j10 -p 389-ds-base --show-trace
error: while evaluating the attribute _buildInputs_ of the derivation _shell_ at /home/joerg/git/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:85:11:
while evaluating _getOutput_ at /home/joerg/git/nixpkgs/lib/attrsets.nix:450:23, called from undefined position:
while evaluating anonymous function at /home/joerg/git/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:48:15, called from undefined position:
undefined variable _ds-base_ at (string):1:70
```
