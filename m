From: "volhovm" <volhovm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.Yi is broken
Date: Tue, 03 May 2016 17:51:55 +0000
Message-ID: <14967.c216610653@nixpkgs.nixlore.dev>
In-Reply-To: <14967@nixpkgs.nixlore.dev>
References: <14967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14967#issuecomment-216610653
X-GitHub-Login: volhovm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Experiencing the same problem on nixos-unstable with my own haskell project (`stack --nix`).
```
<command line>: can't load .so/.DLL for: libstdc++.so (libstdc++.so: cannot open shared object file: No such file or directory)
```
