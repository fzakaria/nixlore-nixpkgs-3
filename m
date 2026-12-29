From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib1305: init at 20250415
Date: Tue, 29 Dec 2026 18:42:52 +0000
Message-ID: <608891.c8196036377@nixpkgs.nixlore.dev>
In-Reply-To: <608891@nixpkgs.nixlore.dev>
References: <608891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608891#issuecomment-8196036377
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 2299cfa0953a4e0de05b3badb89e003dea5e1471 → 098b94d4c6e842fad377a5f6b1c90a9b924b3434

Expand this for more info
```sh
npb -s aarch64-darwin --base 2299cfa0953a4e0de05b3badb89e003dea5e1471 --head 714c8468bac9c9e97fc4c22066d64d9c598d031c --patch 714c8468bac9c9e97fc4c22066d64d9c598d031c...098b94d4c6e842fad377a5f6b1c90a9b924b3434
```
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `aarch64-darwin`

➖ → ✅ · 2 packages
- `lib1305.tests.fulltest`
- `lib1305`

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 2299cfa0953a4e0de05b3badb89e003dea5e1471 → 098b94d4c6e842fad377a5f6b1c90a9b924b3434

Expand this for more info

To reproduce this, run:
```sh
npb -s x86_64-linux --base 2299cfa0953a4e0de05b3badb89e003dea5e1471 --head 714c8468bac9c9e97fc4c22066d64d9c598d031c --patch 714c8468bac9c9e97fc4c22066d64d9c598d031c...098b94d4c6e842fad377a5f6b1c90a9b924b3434
```
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

➖ → ✅ · 2 packages
- `lib1305.tests.fulltest`
- `lib1305`
