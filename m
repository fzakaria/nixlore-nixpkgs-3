From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solo-python: init at 0.0.15
Date: Fri, 11 Oct 2019 13:34:41 +0000
Message-ID: <69433.c541066903@nixpkgs.nixlore.dev>
In-Reply-To: <69433@nixpkgs.nixlore.dev>
References: <69433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69433#issuecomment-541066903
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sadly I'm getting this error with `nix-review`
```
builder for '/nix/store/hya7zmkwyawgmx21m50npnm9kczxzwfz-python3.7-solo-python-0.0.15.drv' failed with exit code 1; last 10 log lines:
  Writing the record of files                                         I-flit.wheel
  Built wheel: dist/solo_python-0.0.15-py3-none-any.whl               I-flit.wheel
  Finished executing flitBuildPhase
  installing
  Executing pipInstallPhase
  /build/source/dist /build/source
  Processing ./solo_python-0.0.15-py3-none-any.whl
  Collecting fido2==0.7.0 (from solo-python==0.0.15)
    ERROR: Could not find a version that satisfies the requirement fido2==0.7.0 (from solo-python==0.0.15) (from versions: none)
  ERROR: No matching distribution found for fido2==0.7.0 (from solo-python==0.0.15)
cannot build derivation '/nix/store/iczzaacb54v3zzf6z3368rh4sb5dk3bv-env.drv': 1 dependencies couldn't be built
[0 built (1 failed)]
error: build of '/nix/store/iczzaacb54v3zzf6z3368rh4sb5dk3bv-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/69433
1 package failed to build:
python37Packages.solo-python
```
