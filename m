From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dosbox-staging: 0.82.2 -> 0.83.1; nuked-sc55-clap: init at 0.12.0
Date: Thu, 31 Dec 2026 18:04:31 +0000
Message-ID: <608795.c8261737583@nixpkgs.nixlore.dev>
In-Reply-To: <608795@nixpkgs.nixlore.dev>
References: <608795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608795#issuecomment-8261737583
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 1417b54b9c5f208fb6c5a8c08f80984f29416759 → eb19b7e9d450ce434538410f76497b1662cf5339

Generated using [`npb-gha`](https://github.com/iedame/npb-gha)
```sh
npb --no-merge -s x86_64-linux -s aarch64-linux -s aarch64-darwin --base 1417b54b9c5f208fb6c5a8c08f80984f29416759 --head eb19b7e9d450ce434538410f76497b1662cf5339
```
Logs: https://github.com/iedame/npb-gha/actions/runs/53006443935/attempts/1

Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ➖ · 1 package
- `dosbox-staging.tests.version`

✅ → ✅ · 1 package
- `dosbox-staging`

➖ → ✅ · 1 package
- `nuked-sc55-clap`

### `aarch64-linux`

✅ → ➖ · 1 package
- `dosbox-staging.tests.version`

✅ → ✅ · 1 package
- `dosbox-staging`

➖ → ✅ · 1 package
- `nuked-sc55-clap`

### `aarch64-darwin`

➖ → ❌ · 1 package
- `nuked-sc55-clap`

✅ → 🚫 · 1 package
- `dosbox-staging`

✅ → ➖ · 1 package
- `dosbox-staging.tests.version`
