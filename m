From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] top-level/python-packages: add zip support to fetchPypi
Date: Wed, 24 May 2017 13:30:26 +0000
Message-ID: <26059.c303724053@nixpkgs.nixlore.dev>
In-Reply-To: <26059@nixpkgs.nixlore.dev>
References: <26059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26059#issuecomment-303724053
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because there are still older archives out there that use other extensions, like `bz2`, I suggest having an `extension ? "tar.gz"` instead.

> @FRidh fetchPypi only supporting sha256 checksums seems weird, is there any reason for that?

Because that is what https://pypi.org/ offers. But restricting to that is not necessary though.
