From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Octave packages documentation missing
Date: Sat, 19 Dec 2020 09:01:15 +0000
Message-ID: <65398.c748445448@nixpkgs.nixlore.dev>
In-Reply-To: <65398@nixpkgs.nixlore.dev>
References: <65398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65398#issuecomment-748445448
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also made progress, though with a slightly different approach towards the definition of all packages. In anyway, I think we need https://github.com/NixOS/nixpkgs/pull/106586 in order make the packages get the right arguments if octave is overridden - with the extended passthru defined there - for safer usage of blas, lapack and libraries alike.
