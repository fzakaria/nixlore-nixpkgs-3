From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc: maintenance update and support RHEL 6 -like kernels
Date: Fri, 22 Dec 2017 14:15:59 +0000
Message-ID: <32954.c353606157@nixpkgs.nixlore.dev>
In-Reply-To: <32954@nixpkgs.nixlore.dev>
References: <32954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32954#issuecomment-353606157
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least on GitHub it's possible to have a range of commits squashed into one diff: https://github.com/NixOS/nixpkgs/compare/master...dezgeg:arm-work.diff so there's no need to generate dozens of fetchpatch invocations.

It doesn't solve the patch nondeterminism problem though.
