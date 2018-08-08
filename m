From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: 0.46.1 -> 0.47.1
Date: Wed, 08 Aug 2018 19:52:45 +0000
Message-ID: <44748.c411530985@nixpkgs.nixlore.dev>
In-Reply-To: <44748@nixpkgs.nixlore.dev>
References: <44748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44748#issuecomment-411530985
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44748&attempt_id=768357f2-79b8-4813-a823-6ca27b87eda0)

The following builds were skipped because they don't evaluate on x86_64-linux: meson

Partial log (click to expand)
```
Cannot nix-instantiate `meson' because:
GC Warning: Failed to expand heap by 10737418240 bytes
Can't start up: not enough memory

```
