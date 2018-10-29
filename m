From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: include "options" directory in "data" output
Date: Mon, 29 Oct 2018 18:22:11 +0000
Message-ID: <49408.c434024294@nixpkgs.nixlore.dev>
In-Reply-To: <49408@nixpkgs.nixlore.dev>
References: <49408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49408#issuecomment-434024294
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49408&attempt_id=f172857e-045a-4c14-bb57-da0fca138426)

Attempted: gitea

Partial log (click to expand)
```
checking for references to /build in /nix/store/z5ramcyq6ziy49wq7sdslf5jwn66y6lb-gitea-1.5.2-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/801jg5axybzpdncq48nya4wfmx4a68wq-gitea-1.5.2
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/801jg5axybzpdncq48nya4wfmx4a68wq-gitea-1.5.2
checking for references to /build in /nix/store/801jg5axybzpdncq48nya4wfmx4a68wq-gitea-1.5.2...
shrinking RPATHs of ELF executables and libraries in /nix/store/0l10j6aajqh77vwld7ra7p7ypais6inq-gitea-1.5.2-data
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/0l10j6aajqh77vwld7ra7p7ypais6inq-gitea-1.5.2-data
checking for references to /build in /nix/store/0l10j6aajqh77vwld7ra7p7ypais6inq-gitea-1.5.2-data...
/nix/store/z5ramcyq6ziy49wq7sdslf5jwn66y6lb-gitea-1.5.2-bin
```
