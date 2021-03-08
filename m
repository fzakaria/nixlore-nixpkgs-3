From: "teu5us" <teu5us@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add some documentation for quicklisp packages
Date: Mon, 08 Mar 2021 06:55:54 +0000
Message-ID: <26747.c792518999@nixpkgs.nixlore.dev>
In-Reply-To: <26747@nixpkgs.nixlore.dev>
References: <26747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26747#issuecomment-792518999
X-GitHub-Login: teu5us
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (for imperative Quicklisp use I guess one could just generate a one-liner to export `$LD_LIBRARY_PATH` or maybe `$NIX_LDL_LIBRARY_PATH` if wrapper is used, generating the path using `lib.makeLibraryPath`)

As well as CPATH and PKG_CONFIG_PATH (with a C compiler in buildInputs), as some system have parts written in C
