From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snort: 2.9.8.2 -> 2.9.11.1
Date: Wed, 28 Feb 2018 18:11:39 +0000
Message-ID: <36026.c369330361@nixpkgs.nixlore.dev>
In-Reply-To: <36026@nixpkgs.nixlore.dev>
References: <36026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36026#issuecomment-369330361
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36026&attempt_id=2cf87176-ebeb-4f9d-8290-49937d52db4e)

Partial log (click to expand)
```
shrinking /nix/store/ay63vssr2c8z1ay1ak9nj3rjn0wrs4nq-snort-2.9.11.1/lib/snort_dynamicpreprocessor/libsf_imap_preproc.so.0.0.0
shrinking /nix/store/ay63vssr2c8z1ay1ak9nj3rjn0wrs4nq-snort-2.9.11.1/lib/snort_dynamicpreprocessor/libsf_pop_preproc.so.0.0.0
shrinking /nix/store/ay63vssr2c8z1ay1ak9nj3rjn0wrs4nq-snort-2.9.11.1/lib/snort_dynamicpreprocessor/libsf_ftptelnet_preproc.so.0.0.0
shrinking /nix/store/ay63vssr2c8z1ay1ak9nj3rjn0wrs4nq-snort-2.9.11.1/lib/snort_dynamicengine/libsf_engine.so.0.0.0
gzipping man pages under /nix/store/ay63vssr2c8z1ay1ak9nj3rjn0wrs4nq-snort-2.9.11.1/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ay63vssr2c8z1ay1ak9nj3rjn0wrs4nq-snort-2.9.11.1/lib  /nix/store/ay63vssr2c8z1ay1ak9nj3rjn0wrs4nq-snort-2.9.11.1/bin
patching script interpreter paths in /nix/store/ay63vssr2c8z1ay1ak9nj3rjn0wrs4nq-snort-2.9.11.1
checking for references to /build in /nix/store/ay63vssr2c8z1ay1ak9nj3rjn0wrs4nq-snort-2.9.11.1...
/nix/store/ay63vssr2c8z1ay1ak9nj3rjn0wrs4nq-snort-2.9.11.1
```
