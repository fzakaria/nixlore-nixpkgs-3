From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fftw: Re-enable OpenMP with non-GCC and musl
Date: Tue, 11 Feb 2020 15:41:01 +0000
Message-ID: <79815.r356762435@nixpkgs.nixlore.dev>
In-Reply-To: <79815@nixpkgs.nixlore.dev>
References: <79815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79815#pullrequestreview-356762435
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- The change looks good to me
- It builds on darwin for me
- The build finds the `-fopenmp` flag

Reviewed-by: acowley <acowley@users.noreply.github.com>
