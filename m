From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] significantly reduce size of bootstrap gcc and binutils
Date: Wed, 26 Sep 2018 22:13:45 +0000
Message-ID: <36383.c424887021@nixpkgs.nixlore.dev>
In-Reply-To: <36383@nixpkgs.nixlore.dev>
References: <36383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36383#issuecomment-424887021
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36383&attempt_id=924c796b-a08b-4237-acef-d5bec231b22e)

Attempted: binutils, gcc7

Partial log (click to expand)
```
these paths will be fetched (0.01 MiB download, 0.02 MiB unpacked):
  /nix/store/icvmi8fyfykw8pkfi1shl3nhjwb0x0ni-binutils-wrapper-2.30
copying path '/nix/store/icvmi8fyfykw8pkfi1shl3nhjwb0x0ni-binutils-wrapper-2.30' from 'https://cache.nixos.org'...
/nix/store/icvmi8fyfykw8pkfi1shl3nhjwb0x0ni-binutils-wrapper-2.30
/nix/store/qidjv1minlnixkgxp61919id2hb71s4b-gcc-wrapper-7.3.0
```
