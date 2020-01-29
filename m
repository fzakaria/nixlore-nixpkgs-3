From: "drewboardman" <drewboardman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't load .so/.DLL for: /nix/store .... GLIBC_PRIVATE not defined in file libc.so.6 with link time reference)
Date: Wed, 29 Jan 2020 22:22:40 +0000
Message-ID: <31846.c579989180@nixpkgs.nixlore.dev>
In-Reply-To: <31846@nixpkgs.nixlore.dev>
References: <31846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31846#issuecomment-579989180
X-GitHub-Login: drewboardman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting this same error, but only on my test files:

```shell
"can't load .so/.DLL for: /nix/store/681354n3k44r8z90m35hm8945vsp95h1-glibc-2.27/lib/libpthread.so (/nix/store/681354n3k44r8z90m35hm8945vsp95h1-glibc-2.27/lib/libpthread.so.0: undefined symbol: __libc_vfork, version GLIBC_PRIVATE)"
```
