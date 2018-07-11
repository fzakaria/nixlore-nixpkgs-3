From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memcached: 1.5.8 -> 1.5.9
Date: Wed, 11 Jul 2018 10:16:32 +0000
Message-ID: <43337.c404118966@nixpkgs.nixlore.dev>
In-Reply-To: <43337@nixpkgs.nixlore.dev>
References: <43337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43337#issuecomment-404118966
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43337&attempt_id=d6d74b7c-32f9-4034-ac04-46ca88237b2e)

Attempted: memcached

Partial log (click to expand)
```
 /nix/store/5q51r2d0xzs4hi8rb661drpf83mhm4b4-coreutils-8.29/bin/install -c -m 644 protocol_binary.h '/nix/store/bxrgd7dhard0cv1vcfnrfls9zqbb0lkk-memcached-1.5.9/include/memcached'
make[3]: Leaving directory '/private/tmp/nix-build-memcached-1.5.9.drv-0/memcached-1.5.9'
make[2]: Leaving directory '/private/tmp/nix-build-memcached-1.5.9.drv-0/memcached-1.5.9'
make[1]: Leaving directory '/private/tmp/nix-build-memcached-1.5.9.drv-0/memcached-1.5.9'
post-installation fixup
gzipping man pages under /nix/store/bxrgd7dhard0cv1vcfnrfls9zqbb0lkk-memcached-1.5.9/share/man/
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/bxrgd7dhard0cv1vcfnrfls9zqbb0lkk-memcached-1.5.9/bin
patching script interpreter paths in /nix/store/bxrgd7dhard0cv1vcfnrfls9zqbb0lkk-memcached-1.5.9
/nix/store/bxrgd7dhard0cv1vcfnrfls9zqbb0lkk-memcached-1.5.9
```
