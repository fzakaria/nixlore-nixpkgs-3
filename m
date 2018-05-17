From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dash: 0.5.10 -> 0.5.10.1
Date: Thu, 17 May 2018 15:04:51 +0000
Message-ID: <40677.c389899406@nixpkgs.nixlore.dev>
In-Reply-To: <40677@nixpkgs.nixlore.dev>
References: <40677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40677#issuecomment-389899406
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40677&attempt_id=16ce241c-a7a0-4509-8fcc-c731605fbc6a)

Attempted: dash

Partial log (click to expand)
```
make[1]: Leaving directory '/build/dash-0.5.10.1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4rc4zmmd5hgv8d49fs9kmk6r4i844z9l-dash-0.5.10.1
shrinking /nix/store/4rc4zmmd5hgv8d49fs9kmk6r4i844z9l-dash-0.5.10.1/bin/dash
gzipping man pages under /nix/store/4rc4zmmd5hgv8d49fs9kmk6r4i844z9l-dash-0.5.10.1/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4rc4zmmd5hgv8d49fs9kmk6r4i844z9l-dash-0.5.10.1/bin
patching script interpreter paths in /nix/store/4rc4zmmd5hgv8d49fs9kmk6r4i844z9l-dash-0.5.10.1
checking for references to /build in /nix/store/4rc4zmmd5hgv8d49fs9kmk6r4i844z9l-dash-0.5.10.1...
/nix/store/4rc4zmmd5hgv8d49fs9kmk6r4i844z9l-dash-0.5.10.1
```
