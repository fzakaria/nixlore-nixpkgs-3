From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross Compiling Haskell to Windows
Date: Wed, 07 Apr 2021 02:24:23 +0000
Message-ID: <36200.c814553677@nixpkgs.nixlore.dev>
In-Reply-To: <36200@nixpkgs.nixlore.dev>
References: <36200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36200#issuecomment-814553677
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> /nix/store/ix7ig152gf5dxhb9fhfk3v6q4vc3vawb-x86_64-w64-mingw32-binutils-2.31.1/bin/x86_64-w64-mingw32-ld: libraries/base/dist-install/build/HSbase-4.13.0.0.p_o: too many sections (54972)

So the profiling object has too many sections. The best solution for this I could come up with is to disable profiling.
