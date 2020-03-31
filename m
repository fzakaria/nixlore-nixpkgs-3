From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add BLAS/LAPACK switching mechanism
Date: Tue, 31 Mar 2020 21:13:54 +0000
Message-ID: <83888.r385102388@nixpkgs.nixlore.dev>
In-Reply-To: <83888@nixpkgs.nixlore.dev>
References: <83888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83888#pullrequestreview-385102388
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR allows for a central configuration of blas to be applied on all packages. Before different packages were using different blas, either because no attention was paid, or because a package requires a specific one (e.g. numpy requires `openblasCompat`).

Will passing in a specific blas for a specific package still function due to the renaming of `-l` flags?
