From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file: patch for CVE-2018-10360
Date: Fri, 20 Jul 2018 17:02:42 +0000
Message-ID: <43856.c406663362@nixpkgs.nixlore.dev>
In-Reply-To: <43856@nixpkgs.nixlore.dev>
References: <43856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43856#issuecomment-406663362
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43856&attempt_id=d3d55e72-5929-44fb-86b3-3420fa78a128)

Attempted: file

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-file-5.33.drv-0/file-5.33'
make[1]: Leaving directory '/private/tmp/nix-build-file-5.33.drv-0/file-5.33'
post-installation fixup
gzipping man pages under /nix/store/5mbanp7cl3f59vgrx7x65lamrad9sn7v-file-5.33/share/man/
strip is /nix/store/8axizw5mf6dx7wip65nbkyrmlkhmjhc5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/5mbanp7cl3f59vgrx7x65lamrad9sn7v-file-5.33/lib  /nix/store/5mbanp7cl3f59vgrx7x65lamrad9sn7v-file-5.33/bin
patching script interpreter paths in /nix/store/5mbanp7cl3f59vgrx7x65lamrad9sn7v-file-5.33
/nix/store/5mbanp7cl3f59vgrx7x65lamrad9sn7v-file-5.33
```
