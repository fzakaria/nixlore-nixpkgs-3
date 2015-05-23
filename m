From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposed plan to package the dotNET ecosystem in Nix [Discussion]
Date: Sat, 23 May 2015 17:32:38 +0000
Message-ID: <7938.c104928688@nixpkgs.nixlore.dev>
In-Reply-To: <7938@nixpkgs.nixlore.dev>
References: <7938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7938#issuecomment-104928688
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I can tell, mono-llvm is not required for AOT compilation, it is only needed if you have files that you previously compiled using LLVM, but you can alternatively use `mono –llvm hello.exe` for support without using llvm for those files.
