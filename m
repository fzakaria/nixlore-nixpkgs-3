From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotNET packages
Date: Thu, 04 Jun 2015 20:54:36 +0000
Message-ID: <7955.c109047484@nixpkgs.nixlore.dev>
In-Reply-To: <7955@nixpkgs.nixlore.dev>
References: <7955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7955#issuecomment-109047484
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice work! Thanks. `mono` fails to build (chrooted fedora linux x86_64) with the following error message:

```
Updating Mono key store
Unknown option or file not found '{0}'.
Linux Cert Store Sync - version 4.0.1.0
Synchronize local certs with certs from local Linux trust store.
Copyright 2002, 2003 Motus Technologies. Copyright 2004-2008 Novell. BSD licensed.

Usage: cert-sync [--quiet] system-ca-bundle.crt
Where system-ca-bundle.crt is in PEM format
```
