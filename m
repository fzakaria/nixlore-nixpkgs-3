From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seafile-client: 6.2.2 -> 6.2.3
Date: Mon, 30 Jul 2018 22:14:21 +0000
Message-ID: <44247.c409029397@nixpkgs.nixlore.dev>
In-Reply-To: <44247@nixpkgs.nixlore.dev>
References: <44247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44247#issuecomment-409029397
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44247&attempt_id=642132dd-b15f-48ac-8ca9-36ace47b2586)

Attempted: seafile-client, seafile-shared

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/6nc01lg017dgc8pvw4jq91prk9dybnbb-seafile-client-6.2.3
shrinking /nix/store/6nc01lg017dgc8pvw4jq91prk9dybnbb-seafile-client-6.2.3/bin/.seafile-applet-wrapped
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6nc01lg017dgc8pvw4jq91prk9dybnbb-seafile-client-6.2.3/bin
patching script interpreter paths in /nix/store/6nc01lg017dgc8pvw4jq91prk9dybnbb-seafile-client-6.2.3
checking for references to /build in /nix/store/6nc01lg017dgc8pvw4jq91prk9dybnbb-seafile-client-6.2.3...
postPatchMkspecs
postPatchMkspecs
/nix/store/6nc01lg017dgc8pvw4jq91prk9dybnbb-seafile-client-6.2.3
/nix/store/c3nf2r04swq2hqhliaabmn87hq63h450-seafile-shared-6.2.3
```
