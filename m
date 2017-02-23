From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.pycrypto: deprecate in favor of pycryptodome
Date: Thu, 23 Feb 2017 13:05:48 +0000
Message-ID: <21671.c281986548@nixpkgs.nixlore.dev>
In-Reply-To: <21671@nixpkgs.nixlore.dev>
References: <21671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21671#issuecomment-281986548
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc we don't have a `pycrypto-original` yet. Right now `pycrypto` is a dummy that installs the mostly drop-in replacement `pycryptodome`. In certain cases this works, in others it doesn't. I proposed keeping the dummy, but adding a new `pycrypto-original` that would me marked insecure.
