From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_34.llvm: fix output of llvm-config
Date: Tue, 23 May 2017 16:34:00 +0000
Message-ID: <26024.c303459338@nixpkgs.nixlore.dev>
In-Reply-To: <26024@nixpkgs.nixlore.dev>
References: <26024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26024#issuecomment-303459338
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related, huh:
```
[nix-shell:~/nix/pkgs-1]$ llvm-config --libs
-lLLVM-3.9

[nix-shell:~/nix/pkgs-1]$ llvm-config --libnames
liblibLLVM-3.9.so.so

[nix-shell:~/nix/pkgs-1]$ llvm-config --libfiles
/nix/store/dd2jhw9z93sg9061zkym1r3v817s60k5-llvm-3.9.1-lib/lib/liblibLLVM-3.9.so.so
```
