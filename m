From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Default integer size in Fortran
Date: Wed, 09 Feb 2022 22:49:32 +0000
Message-ID: <35208.c1034277968@nixpkgs.nixlore.dev>
In-Reply-To: <35208@nixpkgs.nixlore.dev>
References: <35208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35208#issuecomment-1034277968
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Improvements: make more use of the `isILP64` flag to indicate how a blas/lapack version (and its consumer) was built. See e.g.:
* https://github.com/NixOS/nixpkgs/pull/158051
* https://github.com/NixOS/nixpkgs/pull/158804
* https://github.com/NixOS/nixpkgs/pull/158484
