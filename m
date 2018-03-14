From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libraw: 0.18.7 -> 0.18.8
Date: Wed, 14 Mar 2018 23:04:03 +0000
Message-ID: <37036.c373204047@nixpkgs.nixlore.dev>
In-Reply-To: <37036@nixpkgs.nixlore.dev>
References: <37036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37036#issuecomment-373204047
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37036&attempt_id=135e9926-570e-4f17-abb4-bd93c594914f)

Attempted: libraw

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/4nxp7zhlkwr6fdsqf75zffni7r1rsnc0-libraw-0.18.8-dev
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/4nxp7zhlkwr6fdsqf75zffni7r1rsnc0-libraw-0.18.8-dev/lib
patching script interpreter paths in /nix/store/4nxp7zhlkwr6fdsqf75zffni7r1rsnc0-libraw-0.18.8-dev
checking for references to /build in /nix/store/4nxp7zhlkwr6fdsqf75zffni7r1rsnc0-libraw-0.18.8-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/bjspxl18mq1qdinvwikd77xxw3gcyw6p-libraw-0.18.8-doc
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/bjspxl18mq1qdinvwikd77xxw3gcyw6p-libraw-0.18.8-doc
checking for references to /build in /nix/store/bjspxl18mq1qdinvwikd77xxw3gcyw6p-libraw-0.18.8-doc...
/nix/store/k3cxddpbxlpyp3dx8gqif6s7c63zzbrm-libraw-0.18.8
```
