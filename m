From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd: 1.1.2 -> 1.2.1
Date: Tue, 16 Oct 2018 06:02:39 +0000
Message-ID: <48519.c430111664@nixpkgs.nixlore.dev>
In-Reply-To: <48519@nixpkgs.nixlore.dev>
References: <48519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48519#issuecomment-430111664
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48519&attempt_id=9da66680-9666-4d94-b456-1c97a0c87e11)

Attempted: fwupd

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/8yvqrjjsf0nyxdkwx8lgbpgxk5466nmi-fwupd-1.1.3-installedTests
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/8yvqrjjsf0nyxdkwx8lgbpgxk5466nmi-fwupd-1.1.3-installedTests
checking for references to /build in /nix/store/8yvqrjjsf0nyxdkwx8lgbpgxk5466nmi-fwupd-1.1.3-installedTests...
Wrapping program /nix/store/5y1yq7i7nmmk7x8iw294asf7hbds72b1-fwupd-1.1.3/bin/fwupdmgr
Wrapping program /nix/store/5y1yq7i7nmmk7x8iw294asf7hbds72b1-fwupd-1.1.3/bin/dfu-tool
Wrapping program /nix/store/5y1yq7i7nmmk7x8iw294asf7hbds72b1-fwupd-1.1.3/libexec/fwupd/fwupd
Wrapping program /nix/store/5y1yq7i7nmmk7x8iw294asf7hbds72b1-fwupd-1.1.3/libexec/fwupd/fwupdate
Wrapping program /nix/store/5y1yq7i7nmmk7x8iw294asf7hbds72b1-fwupd-1.1.3/libexec/fwupd/fwupdtool
/nix/store/5y1yq7i7nmmk7x8iw294asf7hbds72b1-fwupd-1.1.3
```
