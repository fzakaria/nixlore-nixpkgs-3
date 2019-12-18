From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sundials: replace liblapack by openblas
Date: Wed, 18 Dec 2019 12:17:35 +0000
Message-ID: <75823.c567008490@nixpkgs.nixlore.dev>
In-Reply-To: <75823@nixpkgs.nixlore.dev>
References: <75823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75823#issuecomment-567008490
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using OpenBLAS for performance sounds reasonable.

In terms of building and passing tests: The sundials pass on both linux amd64 and aarch64 - for some reasons ofborg hasn't reported back about macos yet, and I lack the hardware to properly test this.
