From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpi4py fails test suite
Date: Thu, 22 Apr 2021 06:07:08 +0000
Message-ID: <27854.c824565771@nixpkgs.nixlore.dev>
In-Reply-To: <27854@nixpkgs.nixlore.dev>
References: <27854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27854#issuecomment-824565771
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS 17.x is EoL, and on 20.09 this package builds without errors. Closing.

```sh
git checkout release-20.09
nix-build -A python27Packages.mpi4py
...
/nix/store/v0nqykgin5j6a31fp7y1pl36zggy254p-python2.7-mpi4py-3.0.3
```
