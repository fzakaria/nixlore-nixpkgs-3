From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quagga: 1.2.2 -> 1.2.4
Date: Wed, 28 Feb 2018 15:31:18 +0000
Message-ID: <35985.c369276155@nixpkgs.nixlore.dev>
In-Reply-To: <35985@nixpkgs.nixlore.dev>
References: <35985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35985#issuecomment-369276155
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35985&attempt_id=cce7f85b-566d-4d1e-b278-ae8305d01d4c)

Partial log (click to expand)
```
shrinking /nix/store/dc14qmxjkk3hv4rwnjdzad4919aaczvs-quagga-1.2.4/lib/libospf.so.0.0.0
shrinking /nix/store/dc14qmxjkk3hv4rwnjdzad4919aaczvs-quagga-1.2.4/lib/libfpm_pb.so.0.0.0
shrinking /nix/store/dc14qmxjkk3hv4rwnjdzad4919aaczvs-quagga-1.2.4/lib/libquagga_pb.so.0.0.0
shrinking /nix/store/dc14qmxjkk3hv4rwnjdzad4919aaczvs-quagga-1.2.4/lib/libzebra.so.1.0.0
gzipping man pages under /nix/store/dc14qmxjkk3hv4rwnjdzad4919aaczvs-quagga-1.2.4/share/man/
strip is /nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/dc14qmxjkk3hv4rwnjdzad4919aaczvs-quagga-1.2.4/lib  /nix/store/dc14qmxjkk3hv4rwnjdzad4919aaczvs-quagga-1.2.4/libexec  /nix/store/dc14qmxjkk3hv4rwnjdzad4919aaczvs-quagga-1.2.4/bin
patching script interpreter paths in /nix/store/dc14qmxjkk3hv4rwnjdzad4919aaczvs-quagga-1.2.4
checking for references to /build in /nix/store/dc14qmxjkk3hv4rwnjdzad4919aaczvs-quagga-1.2.4...
/nix/store/dc14qmxjkk3hv4rwnjdzad4919aaczvs-quagga-1.2.4
```
