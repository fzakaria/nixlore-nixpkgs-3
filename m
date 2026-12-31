From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dep-scan: 6.3.2 -> 7.0.0
Date: Thu, 31 Dec 2026 11:18:11 +0000
Message-ID: <609696.c8252475358@nixpkgs.nixlore.dev>
In-Reply-To: <609696@nixpkgs.nixlore.dev>
References: <609696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609696#issuecomment-8252475358
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · f09e43326ed89221e28405970a75f72ae994edb9 → 969f2e1b8a7ca3309ee81b62cdf8f83ac2399795
```sh
npb -s aarch64-darwin --base f09e43326ed89221e28405970a75f72ae994edb9 --head 5f94d50ef45272ec58469993d51726cd9f976d7d --patch 5f94d50ef45272ec58469993d51726cd9f976d7d...969f2e1b8a7ca3309ee81b62cdf8f83ac2399795
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `aarch64-darwin`

➖ → ❌ · 1 package
- `dep-scan.tests.pytest`

✅ → ➖ · 2 packages
- `python314Packages.ds-reporting-lib`
- `python315Packages.ds-reporting-lib`

✅ → ✅ · 6 packages
- `dep-scan`
- `python314Packages.appthreat-vulnerability-db`
- `python314Packages.ds-analysis-lib`
- `python314Packages.ds-server-lib`
- `python314Packages.ds-xbom-lib`
- `python315Packages.ds-xbom-lib`

🚫 → ✅ · 1 package
- `dep-scan.tests.scan`
