From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pyprof2calltree is hard-coded to Python 2, fails for Python 3 profile results
Date: Tue, 13 Aug 2019 16:15:49 +0000
Message-ID: <66511.c520903312@nixpkgs.nixlore.dev>
In-Reply-To: <66511@nixpkgs.nixlore.dev>
References: <66511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66511#issuecomment-520903312
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As `pyprof2calltree` can also be used as a library it would make sense to move it into `python3Packages` and let the default `pyprof2calltree` attribute be Python 3.
