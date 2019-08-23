From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openblas: trouble with DYANAMIC_ARCH feature and bug in AVX512 code
Date: Fri, 23 Aug 2019 11:22:18 +0000
Message-ID: <59708.c524278721@nixpkgs.nixlore.dev>
In-Reply-To: <59708@nixpkgs.nixlore.dev>
References: <59708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59708#issuecomment-524278721
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

openblas is built with the `NO_AVX512` option, which by passes the problem.
