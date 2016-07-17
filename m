From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.rpy2 doesn't install correctly
Date: Sun, 17 Jul 2016 10:19:19 +0000
Message-ID: <16485.c233174969@nixpkgs.nixlore.dev>
In-Reply-To: <16485@nixpkgs.nixlore.dev>
References: <16485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16485#issuecomment-233174969
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In 52896c8c8641c2305dd7fb9b0c551839c16d1fa3 I updated the version of `rpy2` and fixed testsuite invokation. Unfortunately I wasn't able to solve the readline issue. Propagating `readline` didn't solve the issue. In the case of Python 2.x we likely need to add `self.readline` or `modules.readline` but at this stage that didn't matter.
