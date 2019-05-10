From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreutils: fix musl cross compilation
Date: Fri, 10 May 2019 19:43:03 +0000
Message-ID: <61250.c491408166@nixpkgs.nixlore.dev>
In-Reply-To: <61250@nixpkgs.nixlore.dev>
References: <61250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61250#issuecomment-491408166
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch as is does not apply to the tarball that is distributed on the mirrors. Partly because the sources changed in between, partly because the stuff that happens during `./boostrap` in coreutils is not obvious, i.e, not all files in gnulib are copied to coreutils.
