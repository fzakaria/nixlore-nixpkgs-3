From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-packages: ghc-syb-utils tests failing
Date: Tue, 27 Jun 2017 13:02:53 +0000
Message-ID: <26689.c311351300@nixpkgs.nixlore.dev>
In-Reply-To: <26689@nixpkgs.nixlore.dev>
References: <26689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26689#issuecomment-311351300
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.2.3.2 also fails to build, the test suite builds but fails with an error. It might be because GHCs >= 8.0 aren't officially supported by the project according to their README. The tests pass when building with ghc7103.
Versions of the package prior to 0.2.3.1 didn't contain a test suite.
