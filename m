From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pdf-quench: init at 1.0.5
Date: Mon, 23 Apr 2018 19:39:40 +0000
Message-ID: <39379.c383697403@nixpkgs.nixlore.dev>
In-Reply-To: <39379@nixpkgs.nixlore.dev>
References: <39379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39379#issuecomment-383697403
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39379&attempt_id=d1584531-7d43-4133-a444-5726ae807764)

Attempted: pdf-quench

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/syiaw2wqb3gl7mmc77qln8n8dg16yvpm-pdf-quench-1.0.5/bin/pdf-quench
shrinking RPATHs of ELF executables and libraries in /nix/store/syiaw2wqb3gl7mmc77qln8n8dg16yvpm-pdf-quench-1.0.5
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/syiaw2wqb3gl7mmc77qln8n8dg16yvpm-pdf-quench-1.0.5/bin
patching script interpreter paths in /nix/store/syiaw2wqb3gl7mmc77qln8n8dg16yvpm-pdf-quench-1.0.5
checking for references to /build in /nix/store/syiaw2wqb3gl7mmc77qln8n8dg16yvpm-pdf-quench-1.0.5...
wrapping `/nix/store/syiaw2wqb3gl7mmc77qln8n8dg16yvpm-pdf-quench-1.0.5/bin/.pdf-quench-wrapped'...
/nix/store/syiaw2wqb3gl7mmc77qln8n8dg16yvpm-pdf-quench-1.0.5
```
