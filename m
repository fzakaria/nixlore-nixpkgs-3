From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] samba: 4.3.1 -> 4.3.6 for CVE-2015-7560 CVE-2016-0771
Date: Mon, 14 Mar 2016 15:07:26 +0000
Message-ID: <13919.c196358617@nixpkgs.nixlore.dev>
In-Reply-To: <13919@nixpkgs.nixlore.dev>
References: <13919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13919#issuecomment-196358617
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now samba itself is failing to build, but I'm not sure what the resolution of this is. Investigating, but if anyone knows the solution, that'd be great :)

```
Checking linker accepts -Wl,-no-undefined                                                       : Checking for Python version >= 2.4.2                                                            : ok 2.7.11 
Checking for python headers                                                                     : using cache 
Checking for system pyldb-util >= 1.1.24                                                        : not found 
ERROR: System library pyldb-util of version 1.1.24 not found, and bundling disabled
builder for ‘/nix/store/6kcsgmkbm8623g4sf9lkx6sq3idd9513-samba-4.3.6.drv’ failed with exit code 1
error: build of ‘/nix/store/6kcsgmkbm8623g4sf9lkx6sq3idd9513-samba-4.3.6.drv’ failed
```
