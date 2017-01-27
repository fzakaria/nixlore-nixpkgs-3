From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.pycrypto: deprecate in favor of pycryptodome
Date: Fri, 27 Jan 2017 08:13:08 +0000
Message-ID: <21671.c275610946@nixpkgs.nixlore.dev>
In-Reply-To: <21671@nixpkgs.nixlore.dev>
References: <21671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21671#issuecomment-275610946
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aszlig gajim master seems to have changed to pycryptodome and cryptography
https://dev.gajim.org/gajim/gajim/blob/master/requirements.txt

Quite frankly, I wouldn't trust any package that has been using an unsafe library for this long and still hasn't bothered to release a version that is using a safe solution.
