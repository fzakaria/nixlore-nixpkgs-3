From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imagemagick: depend on fftw for fft feature
Date: Sun, 03 Jun 2018 16:53:32 +0000
Message-ID: <41409.c394175409@nixpkgs.nixlore.dev>
In-Reply-To: <41409@nixpkgs.nixlore.dev>
References: <41409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41409#issuecomment-394175409
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41409&attempt_id=fd5489c4-874c-47c4-8f36-fd2214d6c61b)

Attempted: imagemagick

Partial log (click to expand)
```
make[4]: Nothing to be done for 'install-exec-am'.
make[4]: Nothing to be done for 'install-data-am'.
make[4]: Leaving directory '/private/tmp/nix-build-librsvg-2.42.4.drv-0/librsvg-2.42.4/win32'
make[3]: Leaving directory '/private/tmp/nix-build-librsvg-2.42.4.drv-0/librsvg-2.42.4/win32'
make[2]: Leaving directory '/private/tmp/nix-build-librsvg-2.42.4.drv-0/librsvg-2.42.4/win32'
make[1]: Leaving directory '/private/tmp/nix-build-librsvg-2.42.4.drv-0/librsvg-2.42.4'
cat: /nix/store/v7gr5riy9xksjkp7b8g335sbw85a69rj-gdk-pixbuf-2.36.12/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache: No such file or directory
builder for '/nix/store/p3g1fwz8ricp8fx2l309s3n56m4na24x-librsvg-2.42.4.drv' failed with exit code 1
cannot build derivation '/nix/store/da6674rml35jnr02b6w06dg724klqak7-imagemagick-6.9.9-34.drv': 1 dependencies couldn't be built
error: build of '/nix/store/da6674rml35jnr02b6w06dg724klqak7-imagemagick-6.9.9-34.drv' failed
```
