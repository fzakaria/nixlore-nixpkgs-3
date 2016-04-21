From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wsmancli: build failure
Date: Thu, 21 Apr 2016 20:32:11 +0000
Message-ID: <14872.c213102431@nixpkgs.nixlore.dev>
In-Reply-To: <14872@nixpkgs.nixlore.dev>
References: <14872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14872#issuecomment-213102431
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The salient part of the build error is:

> /nix/store/[...]-binutils-2.26-dev/bin/ld: warning: libssl.so.1.0.0,
>  needed by /nix/store/[...]-openwsman-2.6.0/lib64/libwsman_curl_clie
> nt_transport.so, not found (try using -rpath or -rpath-link)
> /nix/store/[...]-binutils-2.26-dev/bin/ld: warning: libcrypto.so.1.0
> .0, needed by /nix/store/[...]-openwsman-2.6.0/lib64/libwsman_curl_c
> lient_transport.so, not found (try using -rpath or -rpath-link)

This error occurs on the release branch as well
