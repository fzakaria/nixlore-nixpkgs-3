From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Python: rewrite buildPythonPackage, support `flit` format
Date: Sun, 04 Dec 2016 13:15:30 +0000
Message-ID: <20894.c264703344@nixpkgs.nixlore.dev>
In-Reply-To: <20894@nixpkgs.nixlore.dev>
References: <20894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20894#issuecomment-264703344
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RonnyPfannschmidt 
- wheel ends with .whl
- setuptools as setup.py - but it should not always be used!
- flit has flit.ini

So yes, we could check the src. Anyway, I don't find it worth it implementing.
