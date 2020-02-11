From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fftw: Re-enable OpenMP with non-GCC and musl
Date: Tue, 11 Feb 2020 10:58:57 +0000
Message-ID: <79815.c584580395@nixpkgs.nixlore.dev>
In-Reply-To: <79815@nixpkgs.nixlore.dev>
References: <79815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79815#issuecomment-584580395
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested by:

* building `pkgsMusl.fftw`
* building `pkgs.fftw` with `stdenv` replaced by `clangStdenv`
* building `pkgsMusl.fftw` with `stdenv` replaced by `clangStdenv`
