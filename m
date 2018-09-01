From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geoclue2: add patch to whitelist elementary's agent
Date: Sat, 01 Sep 2018 10:22:52 +0000
Message-ID: <45872.c417848828@nixpkgs.nixlore.dev>
In-Reply-To: <45872@nixpkgs.nixlore.dev>
References: <45872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45872#issuecomment-417848828
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45872&attempt_id=c51a4db6-4dcb-43a9-950f-fe882885fff3)

Attempted: geoclue2

Partial log (click to expand)
```
checking for references to /build in /nix/store/mvv33vrjf9xvs14h8gv3knmg4pzrq157-geoclue-2.4.12...
shrinking RPATHs of ELF executables and libraries in /nix/store/6d38277ya88gmwglvmy0rhmap1ds0hj5-geoclue-2.4.12-dev
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6d38277ya88gmwglvmy0rhmap1ds0hj5-geoclue-2.4.12-dev/lib
patching script interpreter paths in /nix/store/6d38277ya88gmwglvmy0rhmap1ds0hj5-geoclue-2.4.12-dev
checking for references to /build in /nix/store/6d38277ya88gmwglvmy0rhmap1ds0hj5-geoclue-2.4.12-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/c2rvrhscz59hcwwxvxlysa55fk81ygdl-geoclue-2.4.12-devdoc
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/c2rvrhscz59hcwwxvxlysa55fk81ygdl-geoclue-2.4.12-devdoc
checking for references to /build in /nix/store/c2rvrhscz59hcwwxvxlysa55fk81ygdl-geoclue-2.4.12-devdoc...
```
