From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dde-polkit-agent: init at 0.2.1; dpa-ext-gnomekeyring: init at 0.1.0
Date: Tue, 16 Oct 2018 16:57:59 +0000
Message-ID: <48576.c430314964@nixpkgs.nixlore.dev>
In-Reply-To: <48576@nixpkgs.nixlore.dev>
References: <48576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48576#issuecomment-430314964
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48576&attempt_id=a1296e43-4fda-4b57-ac6e-18cd851f7f0b)

Attempted: deepin.dde-polkit-agent, deepin.dpa-ext-gnomekeyring

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kkgx64mfz02d9x4hvfc01kkvagy6nll8-dpa-ext-gnomekeyring-0.1.0
shrinking /nix/store/kkgx64mfz02d9x4hvfc01kkvagy6nll8-dpa-ext-gnomekeyring-0.1.0/lib/polkit-1-dde/plugins/libdpa-ext-gnomekeyring.so
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kkgx64mfz02d9x4hvfc01kkvagy6nll8-dpa-ext-gnomekeyring-0.1.0/lib
patching script interpreter paths in /nix/store/kkgx64mfz02d9x4hvfc01kkvagy6nll8-dpa-ext-gnomekeyring-0.1.0
checking for references to /build in /nix/store/kkgx64mfz02d9x4hvfc01kkvagy6nll8-dpa-ext-gnomekeyring-0.1.0...
postPatchMkspecs
/nix/store/2mp0d8klnzbvnawmjj5hfx2bcf0nnafr-dde-polkit-agent-0.2.1
/nix/store/kkgx64mfz02d9x4hvfc01kkvagy6nll8-dpa-ext-gnomekeyring-0.1.0
```
