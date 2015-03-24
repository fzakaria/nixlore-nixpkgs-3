From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcxx[abi]: use clang-override stdenv to build
Date: Tue, 24 Mar 2015 13:41:19 +0000
Message-ID: <6942.c85500780@nixpkgs.nixlore.dev>
In-Reply-To: <6942@nixpkgs.nixlore.dev>
References: <6942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6942#issuecomment-85500780
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rough guess that I can't test yet: the combination of clang with purity patches + nativeTools = true is the problem here.
