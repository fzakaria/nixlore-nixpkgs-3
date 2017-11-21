From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update Zotero 5 standalone client
Date: Tue, 21 Nov 2017 09:01:16 +0000
Message-ID: <31479.c345960074@nixpkgs.nixlore.dev>
In-Reply-To: <31479@nixpkgs.nixlore.dev>
References: <31479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31479#issuecomment-345960074
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm reopening this since opening external programs fails with 

> relocation error: /usr/lib/libc.so.6: symbol __tunable_get_val, version GLIBC_PRIVATE not defined in file ld-linux-x86-64.so.2 with link time reference

as in: 

```
/nix/store/mrw4x303zmfxcngggr1vnx38dn20b0i4-bash-4.4-p12/bin/bash: relocation error: /usr/lib/libc.so.6: symbol __tunable_get_val, version GLIBC_PRIVATE not defined in file ld-linux-x86-64.so.2 with link time reference
/nix/store/07q5ay5psyi96lidy3i58lprc0s3mi6p-firefox-unwrapped-51.0.1/lib/firefox-51.0.1/firefox: relocation error: /usr/lib/libc.so.6: symbol __tunable_get_val, version GLIBC_PRIVATE not defined in file ld-linux-x86-64.so.2 with link time reference
/nix/store/07q5ay5psyi96lidy3i58lprc0s3mi6p-firefox-unwrapped-51.0.1/lib/firefox-51.0.1/firefox: relocation error: /usr/lib/libc.so.6: symbol __tunable_get_val, version GLIBC_PRIVATE not defined in file ld-linux-x86-64.so.2 with link time reference

```
