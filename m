From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.cython: Disable tests on aarch64
Date: Mon, 04 Jun 2018 18:07:18 +0000
Message-ID: <41453.c394446544@nixpkgs.nixlore.dev>
In-Reply-To: <41453@nixpkgs.nixlore.dev>
References: <41453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41453#issuecomment-394446544
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41453&attempt_id=81d8a0e0-cbf9-445d-9f70-0ae7cbec975a)

Attempted: python36Packages.cython

Partial log (click to expand)
```

OK
Following tests excluded because of missing dependencies on your system:
   Cython.Coverage
   run.coverage_api
   run.coverage_cmd
   run.coverage_nogil
   run.numpy_pythran
ALL DONE
/nix/store/69lq0i8zjm0fviwp02lxc8grpsr2q740-python3.6-Cython-0.28.2
```
