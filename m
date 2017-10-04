From: "larkery" <larkery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Regression_in_autofs:_cannot_open_mount_module_nfs_(/nix/st?= =?utf-8?q?ore/=E2=80=A6-autofs-5.1.3/lib/autofs/mount=5Fnfs.so:_undefined?= =?utf-8?q?_symbol:_xdr=5Fexports)?=
Date: Wed, 04 Oct 2017 15:02:12 +0000
Message-ID: <28282.c334185167@nixpkgs.nixlore.dev>
In-Reply-To: <28282@nixpkgs.nixlore.dev>
References: <28282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28282#issuecomment-334185167
X-GitHub-Login: larkery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also experiencing this fault, with an autofs configuration that doesn't try to use NFS at all (CIFS instead).

It looks like autofs can't start up at all, so it doesn't matter what's in the configuration.
