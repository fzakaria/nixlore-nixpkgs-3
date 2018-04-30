From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pdf-quench: init at 1.0.5
Date: Mon, 30 Apr 2018 15:31:16 +0000
Message-ID: <39379.c385435104@nixpkgs.nixlore.dev>
In-Reply-To: <39379@nixpkgs.nixlore.dev>
References: <39379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39379#issuecomment-385435104
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39379&attempt_id=355529c3-ad66-408e-be0f-4cac9e0925d9)

Attempted: pdf-quench

Partial log (click to expand)
```
post-installation fixup
Wrapping program /nix/store/3af8xd9fnqpv7fl1jfbkzcq5nz4zryki-pdf-quench-1.0.5/bin/pdf-quench
shrinking RPATHs of ELF executables and libraries in /nix/store/3af8xd9fnqpv7fl1jfbkzcq5nz4zryki-pdf-quench-1.0.5
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3af8xd9fnqpv7fl1jfbkzcq5nz4zryki-pdf-quench-1.0.5/bin
patching script interpreter paths in /nix/store/3af8xd9fnqpv7fl1jfbkzcq5nz4zryki-pdf-quench-1.0.5
/nix/store/3af8xd9fnqpv7fl1jfbkzcq5nz4zryki-pdf-quench-1.0.5/bin/.pdf-quench-wrapped: interpreter directive changed from " /usr/bin/python" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python"
checking for references to /build in /nix/store/3af8xd9fnqpv7fl1jfbkzcq5nz4zryki-pdf-quench-1.0.5...
wrapping `/nix/store/3af8xd9fnqpv7fl1jfbkzcq5nz4zryki-pdf-quench-1.0.5/bin/.pdf-quench-wrapped'...
/nix/store/3af8xd9fnqpv7fl1jfbkzcq5nz4zryki-pdf-quench-1.0.5
```
