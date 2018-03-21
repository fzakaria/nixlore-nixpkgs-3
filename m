From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxHeaders: 4.15 -> 4.15.10
Date: Wed, 21 Mar 2018 01:49:38 +0000
Message-ID: <37497.c374813683@nixpkgs.nixlore.dev>
In-Reply-To: <37497@nixpkgs.nixlore.dev>
References: <37497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37497#issuecomment-374813683
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37497&attempt_id=60bf8bf2-dcd9-457c-ad38-02101930ae79)

Attempted: linuxHeaders

Partial log (click to expand)
```
  INSTALL include/scsi/fc (4 files)
  INSTALL include/sound (15 files)
  INSTALL include/video (3 files)
  INSTALL include/xen (4 files)
  INSTALL include/asm (36 files)
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/v9n39mn07pypaapgkdqzxzj6lbkwk5l9-linux-headers-4.15.10
patching script interpreter paths in /nix/store/v9n39mn07pypaapgkdqzxzj6lbkwk5l9-linux-headers-4.15.10
checking for references to /build in /nix/store/v9n39mn07pypaapgkdqzxzj6lbkwk5l9-linux-headers-4.15.10...
/nix/store/v9n39mn07pypaapgkdqzxzj6lbkwk5l9-linux-headers-4.15.10
```
