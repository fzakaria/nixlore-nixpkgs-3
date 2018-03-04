From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gpredict:_Added_hamlib_to_buildInputs_to_contro?= =?utf-8?q?l_radios,_and_wrapped_=E2=80=A6?=
Date: Sun, 04 Mar 2018 05:37:34 +0000
Message-ID: <36280.c370203673@nixpkgs.nixlore.dev>
In-Reply-To: <36280@nixpkgs.nixlore.dev>
References: <36280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36280#issuecomment-370203673
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36280&attempt_id=b54ad65e-0cea-47dc-a031-4ed7f12937b5)

Partial log (click to expand)
```
Package ‘gpredict-2.2.1’ in /Users/graham/nix-borg/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-ndnd/pkgs/applications/science/astronomy/gpredict/default.nix:20 is not supported on ‘x86_64-darwin’, refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.

```
