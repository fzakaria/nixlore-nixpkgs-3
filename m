From: "lambda-11235" <lambda-11235@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taisei: init at 1.3
Date: Mon, 05 Aug 2019 05:54:16 +0000
Message-ID: <66003.c518095698@nixpkgs.nixlore.dev>
In-Reply-To: <66003@nixpkgs.nixlore.dev>
References: <66003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66003#issuecomment-518095698
X-GitHub-Login: lambda-11235
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One issue I ran into with this package is that it does not properly link with the bundled static libraries if link time optimizations are enabled (it complains of unrecognized symbols that are clearly present). I'm not sure if this is an issue on the Nix side or upstream. Any input would be appreciated.
