From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lutris-free: GOG integration broken due to missing dependency
Date: Fri, 01 Nov 2019 16:24:31 +0000
Message-ID: <65416.c548852036@nixpkgs.nixlore.dev>
In-Reply-To: <65416@nixpkgs.nixlore.dev>
References: <65416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65416#issuecomment-548852036
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having very similar issues with the 'lutris' package on nixos 19.09

I'm trying to use Battle.net from blizzard and getting the following error:

```
00f7:err:winediag:gnutls_initialize failed to load libgnutls, no support for encryption
00f7:err:winediag:gnutls_initialize failed to load libgnutls, no support for pfx import/export
00f7:err:winediag:schan_imp_init Failed to load libgnutls, secure connections will not be available.
```

edit: this issue is unrelated and resolved through #73214
