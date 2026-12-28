From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acr: 2.2.8 -> 2.3.0
Date: Mon, 28 Dec 2026 19:11:02 +0000
Message-ID: <603990.r6535187709@nixpkgs.nixlore.dev>
In-Reply-To: <603990@nixpkgs.nixlore.dev>
References: <603990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603990#pullrequestreview-6535187709
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Checked the following:

- Commit message follows the rules.
- Changes: https://github.com/radareorg/acr/compare/2.2.8...2.3.0
- License still matches the upstream license.
- The package builds on `x86_64-linux` (see `npb` report below).

---

## [`npb`](https://github.com/samestep/npb/tree/v1.3.0) · 218a3718d8a0ed7eddb33557a5b9d1132f067600 → 25b5fb2cb9abdffb05f723da3329283c8184607c
```sh
npb -s x86_64-linux --base 218a3718d8a0ed7eddb33557a5b9d1132f067600 --head 4324a9e62d29c4c6ce208b891430cb61458fa2b4 --patch 4324a9e62d29c4c6ce208b891430cb61458fa2b4...25b5fb2cb9abdffb05f723da3329283c8184607c
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 1 package
- `acr`

Reviewed-by: ameertaweel <ameertaweel@users.noreply.github.com>
