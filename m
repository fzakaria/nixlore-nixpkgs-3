From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Python wrappers for mpi and hdf5 (with mpi support for hdf5)
Date: Sun, 07 Sep 2014 15:29:37 +0000
Message-ID: <3938.c54750065@nixpkgs.nixlore.dev>
In-Reply-To: <3938@nixpkgs.nixlore.dev>
References: <3938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3938#issuecomment-54750065
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We only support 3.3 and 3.4, so something like `disabled = isPy3k;` should be added to `buildPythonPackage`.

This is not documented yet - so no worries :)
