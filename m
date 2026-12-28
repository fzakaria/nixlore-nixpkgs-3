From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hdf5plugin: fix sperr test
Date: Mon, 28 Dec 2026 16:51:17 +0000
Message-ID: <608550.c8157510751@nixpkgs.nixlore.dev>
In-Reply-To: <608550@nixpkgs.nixlore.dev>
References: <608550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608550#issuecomment-8157510751
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 6bf0fe1585bfaa1d0254b81b2a3106e955a949ba → 4058c2bf19ec40259a752b8477d2aa050f3f6a64

Expand this for more info

To reproduce this, run:
```sh
npb -s x86_64-linux --base 6bf0fe1585bfaa1d0254b81b2a3106e955a949ba --head 3fa147385974d180b08dfde86a21edaab32e8c68 --patch 3fa147385974d180b08dfde86a21edaab32e8c68...4058c2bf19ec40259a752b8477d2aa050f3f6a64
```
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

🚫 → ✅ · 10 packages (8 unique)
- `datalab.tests.full` = `python314Packages.datalab-platform.tests.full`
- `datalab` = `python314Packages.datalab-platform`
- `python314Packages.fabio`
- `python314Packages.nexusformat`
- `python314Packages.sigimax`
- `python315Packages.fabio`
- `python315Packages.nexusformat`
- `silx`

❌ → ✅ · 2 packages
- `python314Packages.hdf5plugin`
- `python315Packages.hdf5plugin`
