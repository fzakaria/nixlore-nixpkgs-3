From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add some documentation for quicklisp packages
Date: Tue, 10 Nov 2020 23:34:03 +0000
Message-ID: <26747.c725031212@nixpkgs.nixlore.dev>
In-Reply-To: <26747@nixpkgs.nixlore.dev>
References: <26747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26747#issuecomment-725031212
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(for imperative Quicklisp use I guess one could just generate a one-liner to export `$LD_LIBRARY_PATH` or maybe `$NIX_LDL_LIBRARY_PATH` if wrapper is used, generating the path using `lib.makeLibraryPath`)
