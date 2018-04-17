From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdeApplications.mbox-importer: fix hydra build
Date: Tue, 17 Apr 2018 11:55:06 +0000
Message-ID: <39018.c381964579@nixpkgs.nixlore.dev>
In-Reply-To: <39018@nixpkgs.nixlore.dev>
References: <39018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39018#issuecomment-381964579
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39018&attempt_id=6012b3a1-568b-40bb-acc1-6cc30bdf5e28)

Attempted: kdeApplications.mbox-importer

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kqda7l31wlwvrm1wdlbg7yylb489cc2v-mbox-importer-17.12.3
shrinking /nix/store/kqda7l31wlwvrm1wdlbg7yylb489cc2v-mbox-importer-17.12.3/bin/mboximporter
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kqda7l31wlwvrm1wdlbg7yylb489cc2v-mbox-importer-17.12.3/bin
patching script interpreter paths in /nix/store/kqda7l31wlwvrm1wdlbg7yylb489cc2v-mbox-importer-17.12.3
/nix/store/kqda7l31wlwvrm1wdlbg7yylb489cc2v-mbox-importer-17.12.3
checking for references to /build in /nix/store/kqda7l31wlwvrm1wdlbg7yylb489cc2v-mbox-importer-17.12.3...
postPatchMkspecs
postPatchMkspecs
```
