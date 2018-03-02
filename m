From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librdmacm: 1.0.21 -> 1.1.0
Date: Fri, 02 Mar 2018 03:41:53 +0000
Message-ID: <35797.c369811116@nixpkgs.nixlore.dev>
In-Reply-To: <35797@nixpkgs.nixlore.dev>
References: <35797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35797#issuecomment-369811116
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35797&attempt_id=af880480-48ba-45e9-84da-10eb2cf96301)

Partial log (click to expand)
```
Checking whether the ENCTYPE_ARCFOUR_HMAC key type definition is available                      : ok 
Checking whether the ENCTYPE_ARCFOUR_HMAC_EXP key type definition is available                  : ok 
Checking whether the WRFILE:-keytab is supported                                                : ok 
Checking for KRB5_DEPRECATED define taking an identifier                                        : ok 
Checking whether krb5_creds have flags property                                                 : not found 
Looking for MIT KDC
Checking for program krb5kdc                                                                    : not found 
/tmp/nix-build-samba-4.7.4.drv-0/samba-4.7.4/wscript:168: error: The program ['krb5kdc'] is required
builder for ‘/nix/store/xw0c8gh3km4shd0w1q2bnfixdbgjjlf9-samba-4.7.4.drv’ failed with exit code 1
error: build of ‘/nix/store/xw0c8gh3km4shd0w1q2bnfixdbgjjlf9-samba-4.7.4.drv’ failed
```
