From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snapraid: fix release checksum
Date: Fri, 03 Nov 2017 14:25:46 +0000
Message-ID: <31177.c341718156@nixpkgs.nixlore.dev>
In-Reply-To: <31177@nixpkgs.nixlore.dev>
References: <31177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31177#issuecomment-341718156
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes you are right, we are using the real source tarball, not the preprocessed and autogen'ed release.

However what i've actually meant is that the source tarball checksum changed and i do not really know why and what changed. 

I've mirrored this to https://archive.org/download/nixos-stockholm-tarballs/7gnaq07fdn52hddpiip2czb640qrnrld-v11.1.tar.gz
