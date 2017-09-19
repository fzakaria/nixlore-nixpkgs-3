From: "javgh" <javgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Regression_in_autofs:_cannot_open_mount_module_nfs_(/nix/st?= =?utf-8?q?ore/=E2=80=A6-autofs-5.1.3/lib/autofs/mount=5Fnfs.so:_undefined?= =?utf-8?q?_symbol:_xdr=5Fexports)?=
Date: Tue, 19 Sep 2017 13:09:53 +0000
Message-ID: <28282.c330533700@nixpkgs.nixlore.dev>
In-Reply-To: <28282@nixpkgs.nixlore.dev>
References: <28282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28282#issuecomment-330533700
X-GitHub-Login: javgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also experiencing this issue - autofs in 17.09.git.670b4e2 (Hummingbird) is completely broken for me. I don't even use any NFS filesystems, but after failing with `cannot open mount module nfs (...autofs-5.1.3/lib/autofs/mount_nfs.so: undefined symbol: xdr_exports)` autofs reports `no mounts in table` and does nothing.
