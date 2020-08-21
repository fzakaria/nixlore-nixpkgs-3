From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.scan-build: init at 2.0.18
Date: Fri, 21 Aug 2020 20:27:33 +0000
Message-ID: <80374.c678478584@nixpkgs.nixlore.dev>
In-Reply-To: <80374@nixpkgs.nixlore.dev>
References: <80374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80374#issuecomment-678478584
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks this accidently got shelved.

it no longer builds:

```
https://github.com/NixOS/nixpkgs/pull/80374
2 packages failed to build:
python37Packages.scan-build python38Packages.scan-build
```

not to mention the last official release was 4 years ago, I'm skeptical about how maintained this is. the python ecosystem will move past you if you don't constantly hover over it.
