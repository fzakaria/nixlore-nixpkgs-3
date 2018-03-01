From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Upgrades of some userspace utils for PHP
Date: Thu, 01 Mar 2018 19:28:26 +0000
Message-ID: <36185.c369702819@nixpkgs.nixlore.dev>
In-Reply-To: <36185@nixpkgs.nixlore.dev>
References: <36185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36185#issuecomment-369702819
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36185&attempt_id=1dda3ff8-2f43-4e58-8df9-556db7f4842c)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/varygrgr110fa7lvasnpjlixnrz4b2y6-php-parallel-lint-1.0.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/varygrgr110fa7lvasnpjlixnrz4b2y6-php-parallel-lint-1.0.0/libexec  /nix/store/varygrgr110fa7lvasnpjlixnrz4b2y6-php-parallel-lint-1.0.0/bin
patching script interpreter paths in /nix/store/varygrgr110fa7lvasnpjlixnrz4b2y6-php-parallel-lint-1.0.0
checking for references to /build in /nix/store/varygrgr110fa7lvasnpjlixnrz4b2y6-php-parallel-lint-1.0.0...
/nix/store/lwad5pp4kxk1z9ahjp0s50q7c9sbn14f-phpcs-3.2.3
/nix/store/wwjgd36g5qn58i0xqpwvf3l0k8a3qfyn-phpcbf-3.2.3
/nix/store/varygrgr110fa7lvasnpjlixnrz4b2y6-php-parallel-lint-1.0.0
/nix/store/v3nmg4b427vmklhghsvs7dm9qcfhqw2p-composer-1.6.3
```
