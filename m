From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] novywave: init at 0.2.1
Date: Thu, 17 Dec 2026 11:58:59 +0000
Message-ID: <603536.c7805194697@nixpkgs.nixlore.dev>
In-Reply-To: <603536@nixpkgs.nixlore.dev>
References: <603536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603536#issuecomment-7805194697
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `npb` result for [#603536](https://github.com/NixOS/nixpkgs/pull/603536)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/50042442947/attempts/2

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 1464fbff0fcc7378e593acd5a1866e1f287c1a6c → 8d24a2b65bf29770a055ce4d0e054efeac996c71

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux --base 1464fbff0fcc7378e593acd5a1866e1f287c1a6c --head cea07cc2c7665a7f9c4445005a2cda249fb9c131 --patch cea07cc2c7665a7f9c4445005a2cda249fb9c131...8d24a2b65bf29770a055ce4d0e054efeac996c71
```
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `aarch64-linux`

➖ → ✅ · 1 package
- `novywave`

---

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 1464fbff0fcc7378e593acd5a1866e1f287c1a6c → 8d24a2b65bf29770a055ce4d0e054efeac996c71

Expand this for more info

To reproduce this, run:
```sh
npb -s x86_64-linux --base 1464fbff0fcc7378e593acd5a1866e1f287c1a6c --head cea07cc2c7665a7f9c4445005a2cda249fb9c131 --patch cea07cc2c7665a7f9c4445005a2cda249fb9c131...8d24a2b65bf29770a055ce4d0e054efeac996c71
```
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

➖ → ✅ · 1 package
- `novywave`
