From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.galene.stream: reduce sleep usage
Date: Mon, 28 Dec 2026 13:36:55 +0000
Message-ID: <608441.c8152047086@nixpkgs.nixlore.dev>
In-Reply-To: <608441@nixpkgs.nixlore.dev>
References: <608441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608441#issuecomment-8152047086
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 2b9cd927bf972ca6ab71ec57e4d35494890e5a7e → faf2694ce32b3e7299c30d680062413357f46eef

Expand this for more info

To reproduce this, run:
```sh
npb -p nixosTests.galene.basic -p nixosTests.galene.file-transfer -p nixosTests.galene.stream -p nixosTests.galene.stt -s x86_64-linux --base 2b9cd927bf972ca6ab71ec57e4d35494890e5a7e --head 9a67877fc8176d02307e71eaec64319dd34efc28 --patch 9a67877fc8176d02307e71eaec64319dd34efc28...faf2694ce32b3e7299c30d680062413357f46eef
```
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 4 packages
- `nixosTests.galene.basic`
- `nixosTests.galene.file-transfer`
- `nixosTests.galene.stream`
- `nixosTests.galene.stt`
