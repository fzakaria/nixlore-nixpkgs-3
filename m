From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] jaq: 3.2.0 -> 3.3.0
Date: Wed, 30 Dec 2026 10:49:00 +0000
Message-ID: <609381.c8218423029@nixpkgs.nixlore.dev>
In-Reply-To: <609381@nixpkgs.nixlore.dev>
References: <609381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609381#issuecomment-8218423029
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · d6021a903496fd74e0ba73acac6c4b73e182e957 → ec7e4986300173ead58f9093ffba373dc6dce5f7
```sh
npb -s aarch64-darwin --base d6021a903496fd74e0ba73acac6c4b73e182e957 --head d6021a903496fd74e0ba73acac6c4b73e182e957 --patch d6021a903496fd74e0ba73acac6c4b73e182e957...ec7e4986300173ead58f9093ffba373dc6dce5f7
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `aarch64-darwin`

✅ → ✅ · 3 packages
- `jaq.tests.simple`
- `jaq`
- `vscode-extensions.oxc.oxc-vscode`
