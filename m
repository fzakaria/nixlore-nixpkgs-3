From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mirtk: init at 2.0.0
Date: Thu, 16 Aug 2018 08:49:36 +0000
Message-ID: <44993.c413472944@nixpkgs.nixlore.dev>
In-Reply-To: <44993@nixpkgs.nixlore.dev>
References: <44993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44993#issuecomment-413472944
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44993&attempt_id=7c907056-ea90-4d80-8253-0c13a3ea47c4)

Attempted: mirtk

Partial log (click to expand)
```
shrinking /nix/store/kk6shv8rb8sch86m6vzx74j1v20v6452-mirtk-2.0.0/lib/libMIRTKTransformation.so.2.0.0
shrinking /nix/store/kk6shv8rb8sch86m6vzx74j1v20v6452-mirtk-2.0.0/lib/libMIRTKIO.so.2.0.0
shrinking /nix/store/kk6shv8rb8sch86m6vzx74j1v20v6452-mirtk-2.0.0/lib/libMIRTKImage.so.2.0.0
shrinking /nix/store/kk6shv8rb8sch86m6vzx74j1v20v6452-mirtk-2.0.0/lib/libMIRTKNumerics.so.2.0.0
shrinking /nix/store/kk6shv8rb8sch86m6vzx74j1v20v6452-mirtk-2.0.0/lib/libMIRTKCommon.so.2.0.0
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kk6shv8rb8sch86m6vzx74j1v20v6452-mirtk-2.0.0/lib  /nix/store/kk6shv8rb8sch86m6vzx74j1v20v6452-mirtk-2.0.0/bin
patching script interpreter paths in /nix/store/kk6shv8rb8sch86m6vzx74j1v20v6452-mirtk-2.0.0
checking for references to /build in /nix/store/kk6shv8rb8sch86m6vzx74j1v20v6452-mirtk-2.0.0...
/nix/store/kk6shv8rb8sch86m6vzx74j1v20v6452-mirtk-2.0.0
```
