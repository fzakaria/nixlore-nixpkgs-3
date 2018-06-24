From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gfortran: fix darwin build on hydra
Date: Sun, 24 Jun 2018 13:26:28 +0000
Message-ID: <42523.c399756434@nixpkgs.nixlore.dev>
In-Reply-To: <42523@nixpkgs.nixlore.dev>
References: <42523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42523#issuecomment-399756434
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42523&attempt_id=e185346e-68ff-4cc4-b881-6eea8c04e5b5)

Attempted: gfortran

Partial log (click to expand)
```
these paths will be fetched (33.40 MiB download, 146.03 MiB unpacked):
  /nix/store/40n3swazxkg0swyv4k889d3gwjbaiyyk-gfortran-wrapper-7.3.0
  /nix/store/f7ip2qyvw6g6h3hldj6gipvfga2mayw0-isl-0.17.1
  /nix/store/v20qmizvcgbqf8i5qihrfb3zgh92n3kw-libmpc-1.1.0
  /nix/store/v5rpxrp4gd0g9c5pydps9wc285xkygbk-gfortran-7.3.0
copying path '/nix/store/f7ip2qyvw6g6h3hldj6gipvfga2mayw0-isl-0.17.1' from 'https://cache.nixos.org'...
copying path '/nix/store/v20qmizvcgbqf8i5qihrfb3zgh92n3kw-libmpc-1.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/v5rpxrp4gd0g9c5pydps9wc285xkygbk-gfortran-7.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/40n3swazxkg0swyv4k889d3gwjbaiyyk-gfortran-wrapper-7.3.0' from 'https://cache.nixos.org'...
/nix/store/40n3swazxkg0swyv4k889d3gwjbaiyyk-gfortran-wrapper-7.3.0
```
