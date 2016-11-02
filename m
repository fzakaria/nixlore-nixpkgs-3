From: "pschuprikov" <pschuprikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bear (build tool): ignore wrapper
Date: Wed, 02 Nov 2016 12:58:18 +0000
Message-ID: <20070.c257856749@nixpkgs.nixlore.dev>
In-Reply-To: <20070@nixpkgs.nixlore.dev>
References: <20070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20070#issuecomment-257856749
X-GitHub-Login: pschuprikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, the build also fails on [hydra](https://hydra.nixos.org/build/42987283).

Am I correct that Darwin `stdenv` does not support i386, and, thus, `set(CMAKE_OSX_ARCHITERCTURES ...)` should be removed from [CMakeLists.txt](https://github.com/rizsotto/Bear/blob/master/CMakeLists.txt)?
