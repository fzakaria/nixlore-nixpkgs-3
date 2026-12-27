From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.chromadb: fix tests with pytest 9
Date: Sun, 27 Dec 2026 03:01:54 +0000
Message-ID: <607414.c8110388093@nixpkgs.nixlore.dev>
In-Reply-To: <607414@nixpkgs.nixlore.dev>
References: <607414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607414#issuecomment-8110388093
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 1bf81c59a0b6876123bfb88cce5224da4e17f421 → 80d12c59f3036e1fd899d83d918e41adc49248b8
```sh
npb -s x86_64-linux -s aarch64-linux --base 1bf81c59a0b6876123bfb88cce5224da4e17f421 --head 80d12c59f3036e1fd899d83d918e41adc49248b8
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

🚫 → 🚫 · 1 package
- `open-webui.tests.open-webui`

🚫 → ✅ · 7 packages (6 unique)
- `crewai` = `python314Packages.crewai`
- `open-webui`
- `python314Packages.chromadb.tests.chromadb`
- `python314Packages.langchain-chroma`
- `python314Packages.llama-index-vector-stores-chroma`
- `seagoat`

❌ → ✅ · 1 package
- `python314Packages.chromadb`

### `aarch64-linux`

🚫 → 🚫 · 1 package
- `open-webui.tests.open-webui`

✅ → ✅ · 8 packages (7 unique)
- `crewai` = `python314Packages.crewai`
- `open-webui`
- `python314Packages.chromadb.tests.chromadb`
- `python314Packages.chromadb`
- `python314Packages.langchain-chroma`
- `python314Packages.llama-index-vector-stores-chroma`
- `seagoat`
