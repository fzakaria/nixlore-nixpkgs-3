From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/acme: Allow for time window between cert issue and activation
Date: Sat, 21 Apr 2018 20:04:37 +0000
Message-ID: <31833.c383326021@nixpkgs.nixlore.dev>
In-Reply-To: <31833@nixpkgs.nixlore.dev>
References: <31833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31833#issuecomment-383326021
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.31833&attempt_id=9bebbf70-f80e-43db-97f1-57c6bf789911)

The following builds were skipped because they don't evaluate on x86_64-linux: tests.acme

Partial log (click to expand)
```
while evaluating 'reverseList' at [1m/home/ofborg/ofborg1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c1/lib/lists.nix[0m:281:17, called from [1m/home/ofborg/ofborg1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c1/lib/modules.nix[0m:64:38:
while evaluating 'filterModules' at [1m/home/ofborg/ofborg1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c1/lib/modules.nix[0m:93:31, called from [1m/home/ofborg/ofborg1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c1/lib/modules.nix[0m:64:51:
while evaluating 'closeModules' at [1m/home/ofborg/ofborg1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c1/lib/modules.nix[0m:101:27, called from [1m/home/ofborg/ofborg1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c1/lib/modules.nix[0m:62:16:
while evaluating anonymous function at [1m/home/ofborg/ofborg1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c1/lib/lists.nix[0m:96:29, called from undefined position:
while evaluating anonymous function at [1m/home/ofborg/ofborg1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c1/lib/modules.nix[0m:103:50, called from [1m/home/ofborg/ofborg1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c1/lib/lists.nix[0m:96:32:
while evaluating 'unifyModuleSyntax' at [1m/home/ofborg/ofborg1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c1/lib/modules.nix[0m:118:34, called from [1m/home/ofborg/ofborg1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c1/lib/modules.nix[0m:109:11:
while evaluating 'applyIfFunction' at [1m/home/ofborg/ofborg1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c1/lib/modules.nix[0m:144:29, called from [1m/home/ofborg/ofborg1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c1/lib/modules.nix[0m:109:39:
while evaluating 'isFunction' at [1m/home/ofborg/ofborg1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c1/lib/trivial.nix[0m:161:16, called from [1m/home/ofborg/ofborg1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c1/lib/modules.nix[0m:144:68:
attribute 'cpath' at [1m/home/ofborg/ofborg1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c1/nixos/modules/security/acme.nix[0m:215:17 already defined at [1m/home/ofborg/ofborg1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c1/nixos/modules/security/acme.nix[0m:213:17

```
