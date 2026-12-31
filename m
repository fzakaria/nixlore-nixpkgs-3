From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dep-scan: 6.3.2 -> 7.0.0
Date: Thu, 31 Dec 2026 13:45:59 +0000
Message-ID: <609696.c8255674610@nixpkgs.nixlore.dev>
In-Reply-To: <609696@nixpkgs.nixlore.dev>
References: <609696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609696#issuecomment-8255674610
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · b4899bf1e3e5e70595f1761ad5b057dca260c46a → 8a45fa99e79561026a5f7b7ddbb4b9491bad29f2
```sh
npb -s aarch64-darwin --base b4899bf1e3e5e70595f1761ad5b057dca260c46a --head 5f94d50ef45272ec58469993d51726cd9f976d7d --patch 5f94d50ef45272ec58469993d51726cd9f976d7d...8a45fa99e79561026a5f7b7ddbb4b9491bad29f2
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `aarch64-darwin`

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

➖ → ✅ · 1 package
- `dep-scan.tests.pytest`

🚫 → ✅ · 1 package
- `dep-scan.tests.scan`
