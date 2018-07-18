From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchPypi can result in 404 CURL errors
Date: Wed, 18 Jul 2018 08:08:29 +0000
Message-ID: <43721.c405846903@nixpkgs.nixlore.dev>
In-Reply-To: <43721@nixpkgs.nixlore.dev>
References: <43721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43721#issuecomment-405846903
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want to fetch from PyPI then that is clear no solution. If you're fine with using GitHub, then you can use that indeed. Like I said, if you want to use `fetchPypi` you have to explicitly pass a different `pname`.
