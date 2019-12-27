From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Default integer size in Fortran
Date: Fri, 27 Dec 2019 15:34:48 +0000
Message-ID: <35208.c569292478@nixpkgs.nixlore.dev>
In-Reply-To: <35208@nixpkgs.nixlore.dev>
References: <35208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35208#issuecomment-569292478
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just stumbled over this while trying to fix `fenics`, which (among other issues) has both `openblas` and `openblasCompat` in its closure, leading to a segfault. Maybe we could do something like a setup-hook that checks for conflicts in your `3.` proposal.
