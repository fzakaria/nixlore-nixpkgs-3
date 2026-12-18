From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pylibacl: 0.7.3 -> 0.8.0
Date: Fri, 18 Dec 2026 11:13:14 +0000
Message-ID: <604107.c7838679510@nixpkgs.nixlore.dev>
In-Reply-To: <604107@nixpkgs.nixlore.dev>
References: <604107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604107#issuecomment-7838679510
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failures are flaky on github actions, on a slightly more powerful machine they ran fine.

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 65eb235809627158dade6996c6fe63d349355b14 → 51e6424583963bd646ea44f50d16fefa77e6587a

Expand this for more info

To reproduce this, run:
```sh
npb -s x86_64-linux --base 65eb235809627158dade6996c6fe63d349355b14 --head 0c7e5c3cc0021f6e2a122b141430b6dda1594f13 --patch 0c7e5c3cc0021f6e2a122b141430b6dda1594f13...51e6424583963bd646ea44f50d16fefa77e6587a
```
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 22 packages (21 unique)
- `bup`
- `datalad-gooey`
- `datalad`
- `git-annex-metadata-gui`
- `git-annex` = `haskellPackages.git-annex`
- `python313Packages.datalad-core`
- `python313Packages.datalad-gooey`
- `python313Packages.datalad-next`
- `python313Packages.datalad`
- `python313Packages.git-annex-adapter`
- `python313Packages.heudiconv`
- `python313Packages.pylibacl`
- `python314Packages.datalad-core`
- `python314Packages.datalad-gooey`
- `python314Packages.datalad-next`
- `python314Packages.datalad`
- `python314Packages.git-annex-adapter`
- `python314Packages.heudiconv`
- `python314Packages.pylibacl`
- `rdiff-backup`
- `sc-controller`
