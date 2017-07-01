From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cc-wrapper: improve response file parsing speed
Date: Sat, 01 Jul 2017 04:21:26 +0000
Message-ID: <26974.c312409443@nixpkgs.nixlore.dev>
In-Reply-To: <26974@nixpkgs.nixlore.dev>
References: <26974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26974#issuecomment-312409443
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternatively, bash version could be optimized somewhat further:
https://github.com/orivej/expand-compiler-args/commit/d77495a8b7d295b0f4f10d7e6d9c225f0e8640df reduces `responsefile.txt` parsing time from 2s to 1.2s, `ghc_7.rsp` from 1s to 0.6s.
