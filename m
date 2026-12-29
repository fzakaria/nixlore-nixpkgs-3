From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjxl: make encoding ~1.5x faster by enabling AVX-512
Date: Tue, 29 Dec 2026 05:17:23 +0000
Message-ID: <608462.c8175248182@nixpkgs.nixlore.dev>
In-Reply-To: <608462@nixpkgs.nixlore.dev>
References: <608462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608462#issuecomment-8175248182
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229051723.0Y7EeC3gdY_smOFNQLQwalCyY2lk4OAICC-xKQ5sFfk@z>

How is this supposed to work on older CPUs without AVX-512 instructions? Should `lib.systems.architectures.predicates.avx512Support` be used?
