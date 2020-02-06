From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] subunit: 1.1.0 -> 1.3.0
Date: Thu, 06 Feb 2020 21:02:18 +0000
Message-ID: <78876.r354769291@nixpkgs.nixlore.dev>
In-Reply-To: <78876@nixpkgs.nixlore.dev>
References: <78876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78876#pullrequestreview-354769291
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

fails:
```
builder for '/nix/store/iz7xra43k6630qd4xwrj21xc6j42lfnj-subunit-1.3.0.drv' failed with exit code 2; last 10 log lines:
  unpacking source archive /nix/store/abmxrfp9rvprjgi8j7f5jjpbc3df2fgz-source
  source root is source
  patching sources
  configuring
  no configure script, doing nothing
  building
  no Makefile, doing nothing
  installing
  install flags: SHELL=/nix/store/715fljdrspphbdk255r729zxp4w7lcgk-bash-4.4-p23/bin/bash install
  make: *** No rule to make target 'install'.  Stop.
```
