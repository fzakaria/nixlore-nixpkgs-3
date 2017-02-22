From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LLVM runtime dependency library is not found when linking application
Date: Wed, 22 Feb 2017 08:52:38 +0000
Message-ID: <23042.c281607261@nixpkgs.nixlore.dev>
In-Reply-To: <23042@nixpkgs.nixlore.dev>
References: <23042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23042#issuecomment-281607261
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is already there since commit https://github.com/NixOS/nixpkgs/commit/15af9082ebeb2aece84e426daf7185715cfbb203

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/llvm/3.9/llvm.nix#L46

```
propagatedBuildInputs = [ ncurses zlib ];
```
