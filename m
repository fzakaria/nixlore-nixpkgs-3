From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.pycrypto: deprecate in favor of pycryptodome
Date: Thu, 05 Jan 2017 10:05:24 +0000
Message-ID: <21671.c270607992@nixpkgs.nixlore.dev>
In-Reply-To: <21671@nixpkgs.nixlore.dev>
References: <21671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21671#issuecomment-270607992
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dummy is now in master and not in stable. I suggest we wait and see before we backport this dummy, since most dependents don't have any test suites.
