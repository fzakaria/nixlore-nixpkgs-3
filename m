From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lumo: init
Date: Wed, 10 Jan 2018 23:07:07 +0000
Message-ID: <33691.r88011001@nixpkgs.nixlore.dev>
In-Reply-To: <33691@nixpkgs.nixlore.dev>
References: <33691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33691#pullrequestreview-88011001
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
  inflating: lumo
patching sources
configuring
no configure script, doing nothing
building
no Makefile, doing nothing
installing
/nix/store/zsn4rc9p48hsq6a53357fmk314b0ahg4-stdenv-darwin/setup: line 1239: patchelf: command not found
builder for '/nix/store/nkjgijz1i5wsvs2gg22gg87ydfa67ndx-lumo-1.8.0-beta.drv' failed with exit code 127
error: build of '/nix/store/nkjgijz1i5wsvs2gg22gg87ydfa67ndx-lumo-1.8.0-beta.drv' failed
```
