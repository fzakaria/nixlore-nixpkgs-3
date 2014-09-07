From: "aherrmann" <aherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Python wrappers for mpi and hdf5 (with mpi support for hdf5)
Date: Sun, 07 Sep 2014 17:51:22 +0000
Message-ID: <3938.c54754382@nixpkgs.nixlore.dev>
In-Reply-To: <3938@nixpkgs.nixlore.dev>
References: <3938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3938#issuecomment-54754382
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iElectric I found that the PyPy build fails as well. So, I disabled the package for both Python3, and PyPy with [this PR](https://github.com/NixOS/nixpkgs/pull/4001).
