From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch: 1.2.0 -> 1.4.1, python3Packages.ignite: 0.2.1 -> 0.3.0
Date: Fri, 24 Apr 2020 02:10:22 +0000
Message-ID: <75827.r399594090@nixpkgs.nixlore.dev>
In-Reply-To: <75827@nixpkgs.nixlore.dev>
References: <75827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75827#pullrequestreview-399594090
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks to https://github.com/NixOS/nixpkgs/pull/83888 and the follow-up PR, we can delete a lot of the ad-hoc customization options around `mkl` and `openblas`, as they're now consistently sliced in across the whole distribution via the `blas` meta-package.
