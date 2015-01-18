From: "purefn" <purefn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] disable tests on haskellngPackages.http-media and jwt
Date: Sun, 18 Jan 2015 20:24:51 +0000
Message-ID: <5818.c70424143@nixpkgs.nixlore.dev>
In-Reply-To: <5818@nixpkgs.nixlore.dev>
References: <5818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5818#issuecomment-70424143
X-GitHub-Login: purefn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @peti. I did figure out that the jwt tests aren't building because the source dist on Hackage doesn't have the files and raised an [issue](https://bitbucket.org/ssaasen/haskell-jwt/issue/11/jwt-cant-build-its-own-test-suite) for them.
