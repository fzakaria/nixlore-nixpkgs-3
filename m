From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dde-polkit-agent: init at 0.2.1; dpa-ext-gnomekeyring: init at 0.1.0
Date: Wed, 17 Oct 2018 21:57:59 +0000
Message-ID: <48576.c430804342@nixpkgs.nixlore.dev>
In-Reply-To: <48576@nixpkgs.nixlore.dev>
References: <48576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48576#issuecomment-430804342
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48576&attempt_id=10ede2fb-a67b-4108-a4ca-885d80ec8e39)

Attempted: deepin.dde-polkit-agent, deepin.dpa-ext-gnomekeyring

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pnz2vd0l916nrbn46r99v6f036nfbr43-dpa-ext-gnomekeyring-0.1.0
shrinking /nix/store/pnz2vd0l916nrbn46r99v6f036nfbr43-dpa-ext-gnomekeyring-0.1.0/lib/polkit-1-dde/plugins/libdpa-ext-gnomekeyring.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pnz2vd0l916nrbn46r99v6f036nfbr43-dpa-ext-gnomekeyring-0.1.0/lib
patching script interpreter paths in /nix/store/pnz2vd0l916nrbn46r99v6f036nfbr43-dpa-ext-gnomekeyring-0.1.0
checking for references to /build in /nix/store/pnz2vd0l916nrbn46r99v6f036nfbr43-dpa-ext-gnomekeyring-0.1.0...
postPatchMkspecs
/nix/store/igv5xlyj414jp408f7svab8n8bq5xxlp-dde-polkit-agent-0.2.1
/nix/store/pnz2vd0l916nrbn46r99v6f036nfbr43-dpa-ext-gnomekeyring-0.1.0
```
