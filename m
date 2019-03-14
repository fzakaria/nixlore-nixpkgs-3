From: "sachi059" <sachi059@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cyrus-sasl 2.1.26 -> 2.1.27 w/ cross-compiling support
Date: Thu, 14 Mar 2019 14:09:05 +0000
Message-ID: <50750.c472872153@nixpkgs.nixlore.dev>
In-Reply-To: <50750@nixpkgs.nixlore.dev>
References: <50750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50750#issuecomment-472872153
X-GitHub-Login: sachi059
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi All,
I am also getting similar type of error while cross compiling 

checking for SPNEGO support in GSSAPI libraries... configure: error: in 
configure: error: cannot run test program while cross compiling
See `config.log' for more details

**configure --host=x86_64-unknown-freebsd9 --cache=config.cache --disable-ntlm --disable-otp --disable-sample --enable-gssapi --with-des=no --with-gss-impl=mit**

Even i applied the changes of m4 file as specified by @eburimu 

The machine details 
build system type... x86_64-unknown-linux-gnu
 host system type... x86_64-unknown-freebsd9
 target system type... x86_64-unknown-freebsd9

Any help on this ?
