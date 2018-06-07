From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python.pkgs.tensorflow: wheel version
Date: Thu, 07 Jun 2018 09:48:00 +0000
Message-ID: <41259.c395361258@nixpkgs.nixlore.dev>
In-Reply-To: <41259@nixpkgs.nixlore.dev>
References: <41259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41259#issuecomment-395361258
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting
```
$ nix-build -A python2.pkgs.tensorflow
these derivations will be built:
  /nix/store/clmfhq0nl767d1h61drjgm1qxzbgsq1b-python2.7-tensorflow-1.7.1.drv
building '/nix/store/clmfhq0nl767d1h61drjgm1qxzbgsq1b-python2.7-tensorflow-1.7.1.drv'...
unpacking sources
patching sources
configuring
building
installing
/build/dist /build
Processing ./tensorflow-1.7.1-cp27-none-linux_x86_64.whl
Requirement already satisfied: protobuf>=3.4.0 in /nix/store/rlrjqlpsqvlrhjpk5v9zzhsvdpmmi0dp-python2.7-protobuf-3.5.1.1/lib/python2.7/site-packages (from tensorflow==1.7.1) (3.5.1)
Collecting astor>=0.6.0 (from tensorflow==1.7.1)
  Could not find a version that satisfies the requirement astor>=0.6.0 (from tensorflow==1.7.1) (from versions: )
No matching distribution found for astor>=0.6.0 (from tensorflow==1.7.1)
builder for '/nix/store/clmfhq0nl767d1h61drjgm1qxzbgsq1b-python2.7-tensorflow-1.7.1.drv' failed with exit code 1
```
