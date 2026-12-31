From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.cement: fix build
Date: Thu, 31 Dec 2026 15:26:09 +0000
Message-ID: <609852.c8258062140@nixpkgs.nixlore.dev>
In-Reply-To: <609852@nixpkgs.nixlore.dev>
References: <609852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609852#issuecomment-8258062140
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 248672cd77679becf16e59ab71afca9a3094fd87 → f93b5a8981575ec72c37664643cda3d93119a6f3
```sh
npb -s aarch64-darwin --base 248672cd77679becf16e59ab71afca9a3094fd87 --head b512f4b29e46be295b43e30aab7152b4ea0539a0 --patch b512f4b29e46be295b43e30aab7152b4ea0539a0...f93b5a8981575ec72c37664643cda3d93119a6f3
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `aarch64-darwin`

➖ → ✅ · 1 package
- `cement`

❌ → ✅ · 3 packages
- `awsebcli`
- `python314Packages.cement`
- `python315Packages.cement`
