From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] avr: use new cross compilation infrastructure
Date: Tue, 16 Oct 2018 03:49:40 +0000
Message-ID: <48286.c430091236@nixpkgs.nixlore.dev>
In-Reply-To: <48286@nixpkgs.nixlore.dev>
References: <48286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48286#issuecomment-430091236
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48286&attempt_id=620ecf79-c25a-4717-8fad-2f12175c7f48)

Attempted: gcc, stdenv

The following builds were skipped because they don't evaluate on x86_64-darwin: avrdudess

Partial log (click to expand)
```
  /nix/store/dnyr1mi70mxsyw865b7307544m8szrh0-mpfr-4.0.1
  /nix/store/f31cpaviz7r983b9sdkkm8crmhsmhad6-expand-response-params
  /nix/store/kjk5rnhcnh6r65fmcfyll5wlbfggb3bn-libmpc-1.1.0
copying path '/nix/store/f31cpaviz7r983b9sdkkm8crmhsmhad6-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/dnyr1mi70mxsyw865b7307544m8szrh0-mpfr-4.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/kjk5rnhcnh6r65fmcfyll5wlbfggb3bn-libmpc-1.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/6d95j619zw7n6sbk5dqs36gwrsvif9x0-gcc-7.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/10n6qiaz1piz0gsh05x5i062cscrwi6f-gcc-wrapper-7.3.0' from 'https://cache.nixos.org'...
/nix/store/10n6qiaz1piz0gsh05x5i062cscrwi6f-gcc-wrapper-7.3.0
/nix/store/7l83571b34mmbr1zkxa596vw2wdqxxnh-stdenv-darwin
```
