From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano: 2.9.4 -> 2.9.6
Date: Mon, 30 Apr 2018 19:15:38 +0000
Message-ID: <39744.c385500099@nixpkgs.nixlore.dev>
In-Reply-To: <39744@nixpkgs.nixlore.dev>
References: <39744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39744#issuecomment-385500099
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39744&attempt_id=f8e10398-cc63-40bc-91c8-2d5eaaa03229)

Attempted: nano

Partial log (click to expand)
```
gzipping man pages under /nix/store/1wisca9z49fp47ngy5pbss35ixmlqjfy-nano-2.9.6/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1wisca9z49fp47ngy5pbss35ixmlqjfy-nano-2.9.6/bin
patching script interpreter paths in /nix/store/1wisca9z49fp47ngy5pbss35ixmlqjfy-nano-2.9.6
checking for references to /build in /nix/store/1wisca9z49fp47ngy5pbss35ixmlqjfy-nano-2.9.6...
shrinking RPATHs of ELF executables and libraries in /nix/store/havwvbj6lj9r0zk8kjs8fp48c9vfcq5d-nano-2.9.6-info
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/havwvbj6lj9r0zk8kjs8fp48c9vfcq5d-nano-2.9.6-info
checking for references to /build in /nix/store/havwvbj6lj9r0zk8kjs8fp48c9vfcq5d-nano-2.9.6-info...
/nix/store/1wisca9z49fp47ngy5pbss35ixmlqjfy-nano-2.9.6
```
