From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request intel oneapi
Date: Tue, 13 Feb 2024 00:28:48 +0000
Message-ID: <74148.c1939869208@nixpkgs.nixlore.dev>
In-Reply-To: <74148@nixpkgs.nixlore.dev>
References: <74148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74148#issuecomment-1939869208
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would be awesome since I would love to test the [numba-dpex](https://github.com/IntelPython/numba-dpex) project. However, it needs the oneAPI as a prerequisite (see the pypi page of [dpctl](https://pypi.org/project/dpctl/), a dependency of numba-dpex). I always get the same error message `ImportError: libintlc.so.5: cannot open shared object file: No such file or directory`.
