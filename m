From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.mlt: 6.6.0 -> 6.8.0
Date: Mon, 14 May 2018 08:31:01 +0000
Message-ID: <40481.c388738154@nixpkgs.nixlore.dev>
In-Reply-To: <40481@nixpkgs.nixlore.dev>
References: <40481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40481#issuecomment-388738154
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40481&attempt_id=f575857f-0580-4301-a2a5-8e956951b1e2)

Attempted: libsForQt5.mlt

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/5nyjfpa7wm8as0bfb4b3wjg4gb65dbpj-mlt-6.8.0/lib  /nix/store/5nyjfpa7wm8as0bfb4b3wjg4gb65dbpj-mlt-6.8.0/bin
patching script interpreter paths in /nix/store/5nyjfpa7wm8as0bfb4b3wjg4gb65dbpj-mlt-6.8.0
checking for references to /build in /nix/store/5nyjfpa7wm8as0bfb4b3wjg4gb65dbpj-mlt-6.8.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/vbvigj70lqq1hqgbpgjps62vfvmsx45r-mlt-6.8.0-dev
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vbvigj70lqq1hqgbpgjps62vfvmsx45r-mlt-6.8.0-dev/lib
patching script interpreter paths in /nix/store/vbvigj70lqq1hqgbpgjps62vfvmsx45r-mlt-6.8.0-dev
checking for references to /build in /nix/store/vbvigj70lqq1hqgbpgjps62vfvmsx45r-mlt-6.8.0-dev...
postPatchMkspecs
/nix/store/5nyjfpa7wm8as0bfb4b3wjg4gb65dbpj-mlt-6.8.0
```
