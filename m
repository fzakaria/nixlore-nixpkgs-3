From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.Yi is broken
Date: Tue, 03 May 2016 11:53:21 +0000
Message-ID: <14967.c216506021@nixpkgs.nixlore.dev>
In-Reply-To: <14967@nixpkgs.nixlore.dev>
References: <14967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14967#issuecomment-216506021
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW:

```
[nix-shell:~/src/haskell/yi]$ gcc --print-file-name=libc.so
/nix/store/phffgv3pwihmpdyk8xsz3wv8ydysch8w-glibc-2.23/lib/libc.so

[nix-shell:~/src/haskell/yi]$ gcc --print-file-name=libstdc++.so
libstdc++.so
```

https://ghc.haskell.org/trac/ghc/ticket/5289#comment:35
