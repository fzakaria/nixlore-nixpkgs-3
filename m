From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Sage refactor
Date: Sat, 24 Nov 2018 21:58:53 +0000
Message-ID: <50998.c441398386@nixpkgs.nixlore.dev>
In-Reply-To: <50998@nixpkgs.nixlore.dev>
References: <50998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50998#issuecomment-441398386
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50998&attempt_id=19fc586e-1166-4f95-85c4-e47021ff6c60)

The following builds were skipped because they don't evaluate on aarch64-linux: "sage.tests.override, {, longTests, =, false;, }"

Partial log (click to expand)
```

Cannot nix-instantiate `=' because:
error: attribute '=' in selection path '=' not found

Cannot nix-instantiate `false;' because:
error: attribute 'false;' in selection path 'false;' not found

Cannot nix-instantiate `}"' because:
error: missing closing quote in selection path '}"'

```
