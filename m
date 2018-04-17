From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdeApplications.mbox-importer: fix hydra build
Date: Tue, 17 Apr 2018 11:55:42 +0000
Message-ID: <39018.c381964746@nixpkgs.nixlore.dev>
In-Reply-To: <39018@nixpkgs.nixlore.dev>
References: <39018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39018#issuecomment-381964746
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39018&attempt_id=f7b805db-8e68-4356-9524-d3d296537c35)

Attempted: kdeApplications.mbox-importer

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/m9k8wnvwjdprcl51l7r3k35m9y5n9gr5-mbox-importer-17.12.3
shrinking /nix/store/m9k8wnvwjdprcl51l7r3k35m9y5n9gr5-mbox-importer-17.12.3/bin/mboximporter
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m9k8wnvwjdprcl51l7r3k35m9y5n9gr5-mbox-importer-17.12.3/bin
patching script interpreter paths in /nix/store/m9k8wnvwjdprcl51l7r3k35m9y5n9gr5-mbox-importer-17.12.3
checking for references to /build in /nix/store/m9k8wnvwjdprcl51l7r3k35m9y5n9gr5-mbox-importer-17.12.3...
postPatchMkspecs
postPatchMkspecs
/nix/store/m9k8wnvwjdprcl51l7r3k35m9y5n9gr5-mbox-importer-17.12.3
```
