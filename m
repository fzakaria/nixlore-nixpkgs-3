From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glances: fix build
Date: Thu, 24 Dec 2026 19:11:04 +0000
Message-ID: <606844.c8043619063@nixpkgs.nixlore.dev>
In-Reply-To: <606844@nixpkgs.nixlore.dev>
References: <606844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606844#issuecomment-8043619063
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · f4582cb0186584ad9fd9d85045a3eed49a6e8366 → 3f17abbd571647d6c02f111d9af90b01d6bf0f37
```sh
npb -s x86_64-linux -s aarch64-linux -s aarch64-darwin --base f4582cb0186584ad9fd9d85045a3eed49a6e8366 --head fa018aba818b6cea21ee672720cce1fcb5156456 --patch fa018aba818b6cea21ee672720cce1fcb5156456...3f17abbd571647d6c02f111d9af90b01d6bf0f37
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

🚫 → ✅ · 1 package
- `glances.tests.service`

❌ → ✅ · 1 package
- `glances`

### `aarch64-linux`

🚫 → ✅ · 1 package
- `glances.tests.service`

❌ → ✅ · 1 package
- `glances`

### `aarch64-darwin`

🚫 → 🚫 · 1 package
- `glances.tests.service`

❌ → ✅ · 1 package
- `glances`
