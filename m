From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kind: init at 2ae73f8e
Date: Sat, 06 Oct 2018 11:56:27 +0000
Message-ID: <47967.c427568092@nixpkgs.nixlore.dev>
In-Reply-To: <47967@nixpkgs.nixlore.dev>
References: <47967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47967#issuecomment-427568092
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47967&attempt_id=c8dcb86e-b744-4a92-8737-2a352e0154be)

Attempted: kind

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/iazvvlk2is4kk9jbcq76g21nrg8f0z7q-kind-20181003-2ae73f8-bin
shrinking /nix/store/iazvvlk2is4kk9jbcq76g21nrg8f0z7q-kind-20181003-2ae73f8-bin/bin/kind
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/iazvvlk2is4kk9jbcq76g21nrg8f0z7q-kind-20181003-2ae73f8-bin/bin
patching script interpreter paths in /nix/store/iazvvlk2is4kk9jbcq76g21nrg8f0z7q-kind-20181003-2ae73f8-bin
checking for references to /build in /nix/store/iazvvlk2is4kk9jbcq76g21nrg8f0z7q-kind-20181003-2ae73f8-bin...
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
/nix/store/iazvvlk2is4kk9jbcq76g21nrg8f0z7q-kind-20181003-2ae73f8-bin
```
