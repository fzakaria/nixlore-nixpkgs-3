From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libibverbs: added mlx4 and mthca userspace driver plugins
Date: Mon, 18 Apr 2016 12:42:05 +0000
Message-ID: <13968.c211362953@nixpkgs.nixlore.dev>
In-Reply-To: <13968@nixpkgs.nixlore.dev>
References: <13968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13968#issuecomment-211362953
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, samba4 has always built! It failed because I was using a TMPDIR variable pointing to an NFS filesystem due to a storage space problem. It probably failed because of a missing lock feature. Resetting this variable to a local filesystem let the package samba4Full build like a charm.
So, re-checking the nox-review build right now...
