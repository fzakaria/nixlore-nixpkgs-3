From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] avr: use new cross compilation infrastructure
Date: Wed, 17 Oct 2018 03:41:13 +0000
Message-ID: <48286.c430478853@nixpkgs.nixlore.dev>
In-Reply-To: <48286@nixpkgs.nixlore.dev>
References: <48286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48286#issuecomment-430478853
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48286&attempt_id=3c0307ad-9b23-4342-901e-66cbba33d04f)

Attempted: gcc, stdenv

The following builds were skipped because they don't evaluate on x86_64-darwin: avrdudess

Partial log (click to expand)
```

these paths will be fetched (37.20 MiB download, 155.10 MiB unpacked):
  /nix/store/10n6qiaz1piz0gsh05x5i062cscrwi6f-gcc-wrapper-7.3.0
  /nix/store/6d95j619zw7n6sbk5dqs36gwrsvif9x0-gcc-7.3.0
  /nix/store/alrfpp3mnyr5lycdh1xi36mhpclnkv0l-gcc-7.3.0-lib
copying path '/nix/store/alrfpp3mnyr5lycdh1xi36mhpclnkv0l-gcc-7.3.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/6d95j619zw7n6sbk5dqs36gwrsvif9x0-gcc-7.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/10n6qiaz1piz0gsh05x5i062cscrwi6f-gcc-wrapper-7.3.0' from 'https://cache.nixos.org'...
/nix/store/10n6qiaz1piz0gsh05x5i062cscrwi6f-gcc-wrapper-7.3.0
/nix/store/7l83571b34mmbr1zkxa596vw2wdqxxnh-stdenv-darwin
```
