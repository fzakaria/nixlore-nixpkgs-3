From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dust: init at 0.2.3
Date: Wed, 18 Apr 2018 20:24:44 +0000
Message-ID: <39123.c382517567@nixpkgs.nixlore.dev>
In-Reply-To: <39123@nixpkgs.nixlore.dev>
References: <39123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39123#issuecomment-382517567
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39123&attempt_id=09161487-6127-49c6-a192-d0a4d75349d9)

Attempted: du-dust

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/native'
cp: -r not specified; omitting directory 'target/release/deps'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/r5rphzrj5878k231ri8a2yrg7dyj55k5-dust-0.2.3
shrinking /nix/store/r5rphzrj5878k231ri8a2yrg7dyj55k5-dust-0.2.3/bin/dust
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r5rphzrj5878k231ri8a2yrg7dyj55k5-dust-0.2.3/bin
patching script interpreter paths in /nix/store/r5rphzrj5878k231ri8a2yrg7dyj55k5-dust-0.2.3
checking for references to /build in /nix/store/r5rphzrj5878k231ri8a2yrg7dyj55k5-dust-0.2.3...
/nix/store/r5rphzrj5878k231ri8a2yrg7dyj55k5-dust-0.2.3
```
