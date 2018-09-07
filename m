From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluidsynth: 1.1.10 -> 1.1.11
Date: Fri, 07 Sep 2018 06:21:06 +0000
Message-ID: <46288.c419335382@nixpkgs.nixlore.dev>
In-Reply-To: <46288@nixpkgs.nixlore.dev>
References: <46288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46288#issuecomment-419335382
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46288&attempt_id=c862ba25-1237-469a-bd0c-a2e31c67ab2e)

Attempted: fluidsynth

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/vhgr4fazajlm5w34pmnlyr8q8kyn2mxc-fluidsynth-1.1.11
shrinking /nix/store/vhgr4fazajlm5w34pmnlyr8q8kyn2mxc-fluidsynth-1.1.11/bin/fluidsynth
shrinking /nix/store/vhgr4fazajlm5w34pmnlyr8q8kyn2mxc-fluidsynth-1.1.11/lib64/libfluidsynth.so.1.7.2
gzipping man pages under /nix/store/vhgr4fazajlm5w34pmnlyr8q8kyn2mxc-fluidsynth-1.1.11/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vhgr4fazajlm5w34pmnlyr8q8kyn2mxc-fluidsynth-1.1.11/lib64  /nix/store/vhgr4fazajlm5w34pmnlyr8q8kyn2mxc-fluidsynth-1.1.11/bin
patching script interpreter paths in /nix/store/vhgr4fazajlm5w34pmnlyr8q8kyn2mxc-fluidsynth-1.1.11
checking for references to /build in /nix/store/vhgr4fazajlm5w34pmnlyr8q8kyn2mxc-fluidsynth-1.1.11...
moving /nix/store/vhgr4fazajlm5w34pmnlyr8q8kyn2mxc-fluidsynth-1.1.11/lib64/* to /nix/store/vhgr4fazajlm5w34pmnlyr8q8kyn2mxc-fluidsynth-1.1.11/lib
/nix/store/vhgr4fazajlm5w34pmnlyr8q8kyn2mxc-fluidsynth-1.1.11
```
