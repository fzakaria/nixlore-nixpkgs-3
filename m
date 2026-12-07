From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wine64: build with LLVM from Nixpkgs instead of a binary distribution
Date: Mon, 07 Dec 2026 14:10:46 +0000
Message-ID: <598316.c7484649817@nixpkgs.nixlore.dev>
In-Reply-To: <598316@nixpkgs.nixlore.dev>
References: <598316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598316#issuecomment-7484649817
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207141046.PG53PRGMz_W_wzYYAOhfj4uphz-JkTMBMLRkIEUlbjk@z>

I am against unconditional switch to llvm-mingw for x86_64-linux. Better put that change behind the flag, to allow install both builds side by side, and test well.
