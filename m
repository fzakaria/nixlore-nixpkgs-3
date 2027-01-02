From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envoy: fix build with libc++ 23
Date: Sat, 02 Jan 2027 00:35:17 +0000
Message-ID: <610105.c8294806460@nixpkgs.nixlore.dev>
In-Reply-To: <610105@nixpkgs.nixlore.dev>
References: <610105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610105#issuecomment-8294806460
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · de4e7c8f8b542fffc2bcdda3f94625dcb90eac4a → b568dfad5f462ee34a37558dbdebe645de296102

Generated using [`npb-gha`](https://github.com/iedame/npb-gha) ([`2fd1723`](https://github.com/iedame/npb-gha/commit/2fd172386cda62745aba0fdbcba60093f0383c3a))
```sh
npb --no-merge -s x86_64-linux -s aarch64-linux -s aarch64-darwin --base de4e7c8f8b542fffc2bcdda3f94625dcb90eac4a --head b568dfad5f462ee34a37558dbdebe645de296102
```
Commit: [`15902a934bd9517f84dd9d14e5d34dfd2f67ddc6`](https://github.com/NixOS/nixpkgs/commit/15902a934bd9517f84dd9d14e5d34dfd2f67ddc6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/15902a934bd9517f84dd9d14e5d34dfd2f67ddc6..pull/610105/head))

Logs: https://github.com/iedame/npb-gha/actions/runs/53202029532/attempts/1

Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

🚫 → ❌ · 1 package
- `envoy.tests.envoy`

❌ → ✅ · 1 package
- `envoy`

### `aarch64-linux`

❌ → ✅ · 1 package
- `envoy`

🚫 → ❔ · 1 package
- `envoy.tests.envoy`

### `aarch64-darwin` (sandbox = relaxed)

No changes.
