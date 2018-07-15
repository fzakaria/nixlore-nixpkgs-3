From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: cleanup darwin bootstrapping
Date: Sun, 15 Jul 2018 09:05:52 +0000
Message-ID: <43561.c405077627@nixpkgs.nixlore.dev>
In-Reply-To: <43561@nixpkgs.nixlore.dev>
References: <43561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43561#issuecomment-405077627
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43561&attempt_id=e69059ce-36b7-437d-aa2c-fc2244b2ae64)

Attempted: stdenv

Partial log (click to expand)
```
copying path '/nix/store/pvi2gcj6ld1110hq50jvvpgbx5vqqlsf-gnutar-1.30' from 'https://cache.nixos.org'...
copying path '/nix/store/md8970cv4wx2f372phrchv2kkpncy3b4-glibc-2.27-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/67nqds5kzci6cdd83l333m978kj0vjsa-patchelf-0.9' from 'https://cache.nixos.org'...
copying path '/nix/store/6klshpgrh4pzvj4vry2gghcg3fr7v38c-gcc-7.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/sbg5zpv22yx42ybams9lhzkl6338gsa3-diffutils-3.6' from 'https://cache.nixos.org'...
copying path '/nix/store/wy50l2hng1qgz9hcn9al5phbzpzkgkyx-findutils-4.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/92l7k9z192gicq286mfdsv00h765w5ci-binutils-wrapper-2.30' from 'https://cache.nixos.org'...
copying path '/nix/store/py7iw171q6zigwl9vf25ac7d14n6visx-gcc-wrapper-7.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/wkxcvf9babisn0hvwl51krkq3p042088-stdenv-linux' from 'https://cache.nixos.org'...
/nix/store/wkxcvf9babisn0hvwl51krkq3p042088-stdenv-linux
```
