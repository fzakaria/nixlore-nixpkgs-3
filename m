From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] blobfuse: init at 1.0.1-RC-Preview
Date: Fri, 27 Apr 2018 22:32:08 +0000
Message-ID: <39073.c385110598@nixpkgs.nixlore.dev>
In-Reply-To: <39073@nixpkgs.nixlore.dev>
References: <39073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39073#issuecomment-385110598
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39073&attempt_id=c50609ec-1f65-44cb-bef4-57f2103650dc)

Attempted: blobfuse

Partial log (click to expand)
```
-- Install configuration: "Release"
-- Installing: /nix/store/msjxm1qcxxv09cyy3qzw47qgwlqvk21n-blobfuse-1.0.1-RC-Preview/bin/blobfuse
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/msjxm1qcxxv09cyy3qzw47qgwlqvk21n-blobfuse-1.0.1-RC-Preview
shrinking /nix/store/msjxm1qcxxv09cyy3qzw47qgwlqvk21n-blobfuse-1.0.1-RC-Preview/bin/blobfuse
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/msjxm1qcxxv09cyy3qzw47qgwlqvk21n-blobfuse-1.0.1-RC-Preview/bin
patching script interpreter paths in /nix/store/msjxm1qcxxv09cyy3qzw47qgwlqvk21n-blobfuse-1.0.1-RC-Preview
checking for references to /build in /nix/store/msjxm1qcxxv09cyy3qzw47qgwlqvk21n-blobfuse-1.0.1-RC-Preview...
/nix/store/msjxm1qcxxv09cyy3qzw47qgwlqvk21n-blobfuse-1.0.1-RC-Preview
```
