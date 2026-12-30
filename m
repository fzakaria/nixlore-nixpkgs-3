From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.weconnect: drop
Date: Wed, 30 Dec 2026 02:23:14 +0000
Message-ID: <608721.c8207278678@nixpkgs.nixlore.dev>
In-Reply-To: <608721@nixpkgs.nixlore.dev>
References: <608721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608721#issuecomment-8207278678
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As expected:

## [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 81e096cb6b585dba97d20912bbaa789aedfd475f → f8314b47b1302ccc6eef8547a084a47278ece647
```sh
npb -s x86_64-linux -s aarch64-linux -s aarch64-darwin --base 81e096cb6b585dba97d20912bbaa789aedfd475f --head a84ff6f06225dee73380d3141f4eb946d92c08b7 --patch a84ff6f06225dee73380d3141f4eb946d92c08b7...f8314b47b1302ccc6eef8547a084a47278ece647
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ➖ · 4 packages
- `python314Packages.weconnect-mqtt`
- `python314Packages.weconnect`
- `python315Packages.weconnect-mqtt`
- `python315Packages.weconnect`

❌ → ➖ · 1 package
- `vwsfriend`

### `aarch64-linux`

✅ → ➖ · 4 packages
- `python314Packages.weconnect-mqtt`
- `python314Packages.weconnect`
- `python315Packages.weconnect-mqtt`
- `python315Packages.weconnect`

❌ → ➖ · 1 package
- `vwsfriend`

### `aarch64-darwin`

✅ → ➖ · 4 packages
- `python314Packages.weconnect-mqtt`
- `python314Packages.weconnect`
- `python315Packages.weconnect-mqtt`
- `python315Packages.weconnect`

❌ → ➖ · 1 package
- `vwsfriend`
