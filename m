From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentx: init at 2.2.0
Date: Mon, 26 Feb 2018 23:51:05 +0000
Message-ID: <32095.c368693404@nixpkgs.nixlore.dev>
In-Reply-To: <32095@nixpkgs.nixlore.dev>
References: <32095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32095#issuecomment-368693404
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.32095&attempt_id=6df2eacf-0ffe-408a-9a05-8e7728aa1d0a)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/2iblisxy1vr7vzjx1l3l54nv22dr9sm8-opentx-2.2.1
shrinking /nix/store/2iblisxy1vr7vzjx1l3l54nv22dr9sm8-opentx-2.2.1/bin/simulator22
shrinking /nix/store/2iblisxy1vr7vzjx1l3l54nv22dr9sm8-opentx-2.2.1/bin/companion22
shrinking /nix/store/2iblisxy1vr7vzjx1l3l54nv22dr9sm8-opentx-2.2.1/lib/companion22/libopentx-x9d+-simulator.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/2iblisxy1vr7vzjx1l3l54nv22dr9sm8-opentx-2.2.1/lib  /nix/store/2iblisxy1vr7vzjx1l3l54nv22dr9sm8-opentx-2.2.1/bin 
patching script interpreter paths in /nix/store/2iblisxy1vr7vzjx1l3l54nv22dr9sm8-opentx-2.2.1
checking for references to /tmp/nix-build-opentx-2.2.1.drv-0 in /nix/store/2iblisxy1vr7vzjx1l3l54nv22dr9sm8-opentx-2.2.1...
postPatchMkspecs
/nix/store/2iblisxy1vr7vzjx1l3l54nv22dr9sm8-opentx-2.2.1
```
