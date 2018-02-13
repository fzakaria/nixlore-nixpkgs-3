From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP:Refactor Idris packaging infrastructure
Date: Tue, 13 Feb 2018 03:37:40 +0000
Message-ID: <31327.c365141244@nixpkgs.nixlore.dev>
In-Reply-To: <31327@nixpkgs.nixlore.dev>
References: <31327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31327#issuecomment-365141244
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to be able to override `buildPhase` and `checkPhase`. I thought I could before. How can I now?

**Edit**: Namely `*.ipkg` has never worked for me. In my abandoned attempt at something like this PR, I added parameters `pkgName` and `testPkgName`, which where like `mylib.ipkg` and `test.ipkg`, if that makes sense.
