From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shotcut: 18.06.02 -> 18.05.08
Date: Wed, 20 Jun 2018 14:49:25 +0000
Message-ID: <42300.c398778786@nixpkgs.nixlore.dev>
In-Reply-To: <42300@nixpkgs.nixlore.dev>
References: <42300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42300#issuecomment-398778786
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42300&attempt_id=2efb96b0-32ab-41bc-9f21-6b09ad44d08e)

Attempted: shotcut

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/v5q1ry8kdn8ynsar9jlphqp3jib2agnr-shotcut-18.06.02
shrinking /nix/store/v5q1ry8kdn8ynsar9jlphqp3jib2agnr-shotcut-18.06.02/bin/.shotcut-wrapped
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v5q1ry8kdn8ynsar9jlphqp3jib2agnr-shotcut-18.06.02/bin
patching script interpreter paths in /nix/store/v5q1ry8kdn8ynsar9jlphqp3jib2agnr-shotcut-18.06.02
checking for references to /build in /nix/store/v5q1ry8kdn8ynsar9jlphqp3jib2agnr-shotcut-18.06.02...
postPatchMkspecs
postPatchMkspecs
/nix/store/v5q1ry8kdn8ynsar9jlphqp3jib2agnr-shotcut-18.06.02
```
