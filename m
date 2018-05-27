From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: 9.12.1-P2 -> 9.13.0
Date: Sun, 27 May 2018 00:45:22 +0000
Message-ID: <41123.c392297194@nixpkgs.nixlore.dev>
In-Reply-To: <41123@nixpkgs.nixlore.dev>
References: <41123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41123#issuecomment-392297194
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41123&attempt_id=4774d936-a270-4936-8c8d-2fae0de031fc)

Attempted: bind

Partial log (click to expand)
```
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9ir7n5cazzs51yqmzdnhjlh664hzh91p-bind-9.13.0-dnsutils/bin
patching script interpreter paths in /nix/store/9ir7n5cazzs51yqmzdnhjlh664hzh91p-bind-9.13.0-dnsutils
checking for references to /build in /nix/store/9ir7n5cazzs51yqmzdnhjlh664hzh91p-bind-9.13.0-dnsutils...
shrinking RPATHs of ELF executables and libraries in /nix/store/34v327gc0v81lwh113wj5abpar1p7qk2-bind-9.13.0-host
shrinking /nix/store/34v327gc0v81lwh113wj5abpar1p7qk2-bind-9.13.0-host/bin/host
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/34v327gc0v81lwh113wj5abpar1p7qk2-bind-9.13.0-host/bin
patching script interpreter paths in /nix/store/34v327gc0v81lwh113wj5abpar1p7qk2-bind-9.13.0-host
checking for references to /build in /nix/store/34v327gc0v81lwh113wj5abpar1p7qk2-bind-9.13.0-host...
```
