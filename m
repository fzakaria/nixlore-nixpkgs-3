From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grib-api: Provide python bindings
Date: Mon, 22 May 2017 15:13:15 +0000
Message-ID: <25990.c303129921@nixpkgs.nixlore.dev>
In-Reply-To: <25990@nixpkgs.nixlore.dev>
References: <25990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25990#issuecomment-303129921
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh: I tried to split the output, but now when I try to run:
```
export NIX_PATH=nixpkgs=<PATH_TO_NIXPKGS_CLONE>
nix-shell -p pythonPackages.grib-api python --run "python -c 'import gribapi'"
```
I get an import error for `numpy`, which should be a `propagatedBuildInput`. How do I deal with that?
