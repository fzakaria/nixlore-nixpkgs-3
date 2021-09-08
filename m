From: "kthommandra" <kthommandra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Error_updating_nix_store_on_NFS:_removing_extended_attribut?= =?utf-8?q?e_=E2=80=98system.nfs4=5Facl=E2=80=99?=
Date: Wed, 08 Sep 2021 08:10:10 +0000
Message-ID: <29778.c915017041@nixpkgs.nixlore.dev>
In-Reply-To: <29778@nixpkgs.nixlore.dev>
References: <29778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29778#issuecomment-915017041
X-GitHub-Login: kthommandra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Linux kernel NFS client code disables removing system.nfs4_acl xattr 
https://github.com/torvalds/linux/blob/9b76d71fa8be8c52dbc855ab516754f0c93e2980/fs/nfs/nfs4proc.c#L5947
