From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] Preview: deterministic build
Date: Tue, 04 Dec 2018 17:24:24 +0000
Message-ID: <2281.c444183804@nixpkgs.nixlore.dev>
In-Reply-To: <2281@nixpkgs.nixlore.dev>
References: <2281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2281#issuecomment-444183804
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: the [GCC stuff](https://github.com/NixOS/nixpkgs/pull/2281/files#diff-6a1aa6c7a7b76c90dd9b53dfe53ace94) (force-setting `__DATE__` and `__TIME__`) in https://github.com/NixOS/nixpkgs/pull/2281#issuecomment-424810028 has been superseded by `SOURCE_DATE_EPOCH`, which is already set in `stdenv`, and also that the feature for checking for `SOURCE_DATE_POCH` has been patched to the early gcc versions as well (4.9.x, 5.x, 6.x).
