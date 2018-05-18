From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-compiling Clang fails because clang-tblgen must be run.
Date: Fri, 18 May 2018 03:42:12 +0000
Message-ID: <40602.c390085290@nixpkgs.nixlore.dev>
In-Reply-To: <40602@nixpkgs.nixlore.dev>
References: <40602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40602#issuecomment-390085290
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wasn't looking for this but found this as part of mingw-w64 work, seemed relevant:

https://github.com/martell/mingw-w64-clang/blob/master/patches/llvm/0001-fixup-tblgen.patch
