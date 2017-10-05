From: "larkery" <larkery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Regression_in_autofs:_cannot_open_mount_module_nfs_(/nix/st?= =?utf-8?q?ore/=E2=80=A6-autofs-5.1.3/lib/autofs/mount=5Fnfs.so:_undefined?= =?utf-8?q?_symbol:_xdr=5Fexports)?=
Date: Thu, 05 Oct 2017 08:55:56 +0000
Message-ID: <28282.c334402921@nixpkgs.nixlore.dev>
In-Reply-To: <28282@nixpkgs.nixlore.dev>
References: <28282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28282#issuecomment-334402921
X-GitHub-Login: larkery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So a further note on this; the hack above works, but the behaviour of autofs has changed slightly for me, specifically preventing the use of `-Dvar=value` arguments in file maps being passed into the environment for program maps further down the tree. I have no idea why.
