From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autorandr: 1.6 -> 1.7
Date: Tue, 02 Oct 2018 10:27:56 +0000
Message-ID: <47654.c426225184@nixpkgs.nixlore.dev>
In-Reply-To: <47654@nixpkgs.nixlore.dev>
References: <47654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47654#issuecomment-426225184
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47654&attempt_id=53e7d5fd-8758-49a4-a324-46777f50751c)

Attempted: autorandr

Partial log (click to expand)
```
    udevadm control --reload-rules

post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qd6fq3wnwakz9f5icgx00rmd6f5jwfnj-autorandr-1.7
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qd6fq3wnwakz9f5icgx00rmd6f5jwfnj-autorandr-1.7/lib  /nix/store/qd6fq3wnwakz9f5icgx00rmd6f5jwfnj-autorandr-1.7/bin
patching script interpreter paths in /nix/store/qd6fq3wnwakz9f5icgx00rmd6f5jwfnj-autorandr-1.7
/nix/store/qd6fq3wnwakz9f5icgx00rmd6f5jwfnj-autorandr-1.7/bin/autorandr: interpreter directive changed from "/usr/bin/env python" to "/nix/store/s3nl02c26303mfjvaaxnc19f8ks9hc8c-python3-3.6.6/bin/python"
checking for references to /build in /nix/store/qd6fq3wnwakz9f5icgx00rmd6f5jwfnj-autorandr-1.7...
/nix/store/qd6fq3wnwakz9f5icgx00rmd6f5jwfnj-autorandr-1.7
```
