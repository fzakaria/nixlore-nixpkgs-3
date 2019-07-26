From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Error_updating_nix_store_on_NFS:_removing_extended_attribut?= =?utf-8?q?e_=E2=80=98system.nfs4=5Facl=E2=80=99?=
Date: Fri, 26 Jul 2019 20:04:11 +0000
Message-ID: <29778.c515582093@nixpkgs.nixlore.dev>
In-Reply-To: <29778@nixpkgs.nixlore.dev>
References: <29778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29778#issuecomment-515582093
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having this error in Nix 2.1.3 with a CephFS filesystem:

```
error: removing extended attribute 'ceph.dir.entries' from ...: Operation not supported
```

I'd also appreciate if this were made configurable, since indiscriminately removing xattrs from files can cause problems in unusual setups.
