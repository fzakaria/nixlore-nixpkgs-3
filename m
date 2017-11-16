From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Error_updating_nix_store_on_NFS:_removing_extended_attribut?= =?utf-8?q?e_=E2=80=98system.nfs4=5Facl=E2=80=99?=
Date: Thu, 16 Nov 2017 13:29:38 +0000
Message-ID: <29778.c344922665@nixpkgs.nixlore.dev>
In-Reply-To: <29778@nixpkgs.nixlore.dev>
References: <29778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29778#issuecomment-344922665
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just having the same problem on a Lustre file system:
```
error: removing extended attribute ‘lustre.lov’ from ‘/nix/store/y2y67fng7drrqlgfwf92mlf62lmgg7zj-perl-5.24.3/bin/perl5.24.3’: Permission denied
```
