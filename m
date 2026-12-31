From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] dep-scan: run full integration tests
Date: Thu, 31 Dec 2026 13:54:31 +0000
Message-ID: <609763.c8255861671@nixpkgs.nixlore.dev>
In-Reply-To: <609763@nixpkgs.nixlore.dev>
References: <609763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609763#issuecomment-8255861671
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · b4899bf1e3e5e70595f1761ad5b057dca260c46a → c301a3ae3c7b1f517d0a6669e9ba8a6eb9a5b788
```sh
npb -s aarch64-darwin --base b4899bf1e3e5e70595f1761ad5b057dca260c46a --head 5f94d50ef45272ec58469993d51726cd9f976d7d --patch 5f94d50ef45272ec58469993d51726cd9f976d7d...c301a3ae3c7b1f517d0a6669e9ba8a6eb9a5b788
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `aarch64-darwin`

➖ → ⏩ · 1 package
- `python315Packages.atom-tools`

✅ → ➖ · 2 packages
- `python314Packages.ds-reporting-lib`
- `python315Packages.ds-reporting-lib`

✅ → ✅ · 8 packages
- `cdxgen.tests.sbom`
- `cdxgen`
- `dep-scan`
- `python314Packages.appthreat-vulnerability-db`
- `python314Packages.ds-analysis-lib`
- `python314Packages.ds-server-lib`
- `python314Packages.ds-xbom-lib`
- `python315Packages.ds-xbom-lib`

➖ → ✅ · 7 packages
- `cdxgen-golem`
- `cdxgen-kosi`
- `cdxgen-rusi`
- `dep-scan.tests.pytest`
- `dosai`
- `edga`
- `python314Packages.atom-tools`

🚫 → ✅ · 1 package
- `dep-scan.tests.scan`
