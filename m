From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libusb-compat: 0.1.5 -> 0.1.7 && change libusb source to GitHub
Date: Mon, 15 Oct 2018 03:58:52 +0000
Message-ID: <48434.c429701488@nixpkgs.nixlore.dev>
In-Reply-To: <48434@nixpkgs.nixlore.dev>
References: <48434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48434#issuecomment-429701488
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48434&attempt_id=2a17d7bc-c7f3-4133-8850-811f32fe3d46)

The following builds were skipped because they don't evaluate on aarch64-linux: libusb-compat

Partial log (click to expand)
```
Cannot nix-instantiate `libusb-compat' because:
error: attribute 'libusb-compat' in selection path 'libusb-compat' not found

```
