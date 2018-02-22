From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sit: init at 0.1.2
Date: Thu, 22 Feb 2018 11:25:12 +0000
Message-ID: <35329.c367651723@nixpkgs.nixlore.dev>
In-Reply-To: <35329@nixpkgs.nixlore.dev>
References: <35329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35329#issuecomment-367651723
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35329&attempt_id=4e8d71bf-e2c1-472b-b432-ed44c178807d)

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/examples'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/z3y743b0rblkcjzx5nl708zbhyqgqjaa-sit-0.1.2
shrinking /nix/store/z3y743b0rblkcjzx5nl708zbhyqgqjaa-sit-0.1.2/bin/sit-web
shrinking /nix/store/z3y743b0rblkcjzx5nl708zbhyqgqjaa-sit-0.1.2/bin/sit
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/z3y743b0rblkcjzx5nl708zbhyqgqjaa-sit-0.1.2/bin 
patching script interpreter paths in /nix/store/z3y743b0rblkcjzx5nl708zbhyqgqjaa-sit-0.1.2
checking for references to /tmp/nix-build-sit-0.1.2.drv-0 in /nix/store/z3y743b0rblkcjzx5nl708zbhyqgqjaa-sit-0.1.2...
/nix/store/z3y743b0rblkcjzx5nl708zbhyqgqjaa-sit-0.1.2
```
