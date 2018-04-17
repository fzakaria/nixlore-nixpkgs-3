From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gflags: alias to google-gflags
Date: Tue, 17 Apr 2018 15:41:10 +0000
Message-ID: <39075.c382039706@nixpkgs.nixlore.dev>
In-Reply-To: <39075@nixpkgs.nixlore.dev>
References: <39075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39075#issuecomment-382039706
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39075&attempt_id=77bf2907-b53b-472a-b749-3123539ff556)

Attempted: gflags

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/r6pgrqz3yrhkjmm5bcllygzanj734vrd-google-gflags-2.2.1
shrinking /nix/store/r6pgrqz3yrhkjmm5bcllygzanj734vrd-google-gflags-2.2.1/lib/libgflags_nothreads.so.2.2.1
shrinking /nix/store/r6pgrqz3yrhkjmm5bcllygzanj734vrd-google-gflags-2.2.1/lib/libgflags.so.2.2.1
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r6pgrqz3yrhkjmm5bcllygzanj734vrd-google-gflags-2.2.1/lib  /nix/store/r6pgrqz3yrhkjmm5bcllygzanj734vrd-google-gflags-2.2.1/bin
patching script interpreter paths in /nix/store/r6pgrqz3yrhkjmm5bcllygzanj734vrd-google-gflags-2.2.1
/nix/store/r6pgrqz3yrhkjmm5bcllygzanj734vrd-google-gflags-2.2.1/bin/gflags_completions.sh: interpreter directive changed from "/bin/bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/r6pgrqz3yrhkjmm5bcllygzanj734vrd-google-gflags-2.2.1...
/nix/store/r6pgrqz3yrhkjmm5bcllygzanj734vrd-google-gflags-2.2.1
```
