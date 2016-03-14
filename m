From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] samba: 4.3.1 -> 4.3.6 for CVE-2015-7560 CVE-2016-0771
Date: Mon, 14 Mar 2016 17:12:07 +0000
Message-ID: <13919.c196416731@nixpkgs.nixlore.dev>
In-Reply-To: <13919@nixpkgs.nixlore.dev>
References: <13919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13919#issuecomment-196416731
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me it won't even build on master as it is now. (chrooted x86_64-linux) I believe sandboxing is the problem, as I'm getting:

```
Checking for system pyldb-util >= 1.1.24                                                        : not found 
ERROR: System library pyldb-util of version 1.1.24 not found, and bundling disabled
builder for ‘/nix/store/kw2aq9mqfwd7dpifpl0xdxfha059alrv-samba-4.3.6.drv’ failed with exit code 1
```
