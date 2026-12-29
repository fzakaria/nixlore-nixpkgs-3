From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] blint: fix build on darwin
Date: Tue, 29 Dec 2026 06:15:09 +0000
Message-ID: <608792.c8176455326@nixpkgs.nixlore.dev>
In-Reply-To: <608792@nixpkgs.nixlore.dev>
References: <608792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608792#issuecomment-8176455326
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229061509.eIKoxffG07wY-GR5NvaJ2WyEZcMbczJo1yszuqYu9Jw@z>

## [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · ee1394c2db38df628588ca0fc39e5d17fc73247d → b2f8c483f086de1c73829410162118eeb523955c
```sh
npb -s aarch64-darwin --base ee1394c2db38df628588ca0fc39e5d17fc73247d --head 424e40711b30f8cae4528700c75578a8a133b18b --patch 424e40711b30f8cae4528700c75578a8a133b18b...b2f8c483f086de1c73829410162118eeb523955c
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `aarch64-darwin`

✅ → ✅ · 2 packages
- `blint.tests`
- `blint`
