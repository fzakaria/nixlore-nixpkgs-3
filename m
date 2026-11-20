From: "i-love-lean" <i-love-lean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lean4: 4.35.0 -> 4.37.0, unify with `leanPackages.lean4`
Date: Fri, 20 Nov 2026 18:26:13 +0000
Message-ID: <587419.c7047399936@nixpkgs.nixlore.dev>
In-Reply-To: <587419@nixpkgs.nixlore.dev>
References: <587419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587419#issuecomment-7047399936
X-GitHub-Login: i-love-lean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261120182613.78D_KQmi2e5yUL2LofBdA29OW_HngWq1PQrInkH2tqg@z>

@alejo7797 Could we make this package also build `leanchecker-paranoid`, `lean4lean`, `nanoda_bin`, `con-leche`, and `con-ron`? They are used for the new [lake check --paranoid](https://leodemoura.github.io/blog/2026-10-15-lean-now-ships-with-verified-kernels/) feature (added in v4.35.0).
