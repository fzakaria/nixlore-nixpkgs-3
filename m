From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Sage refactor
Date: Sat, 24 Nov 2018 21:59:00 +0000
Message-ID: <50998.c441398390@nixpkgs.nixlore.dev>
In-Reply-To: <50998@nixpkgs.nixlore.dev>
References: <50998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50998#issuecomment-441398390
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50998&attempt_id=ad8ad4e1-971a-4ed7-9909-9771c2e6c713)

The following builds were skipped because they don't evaluate on x86_64-darwin: "sage.tests.override, {, longTests, =, false;, }"

Partial log (click to expand)
```

Cannot nix-instantiate `=' because:
error: attribute '=' in selection path '=' not found

Cannot nix-instantiate `false;' because:
error: attribute 'false;' in selection path 'false;' not found

Cannot nix-instantiate `}"' because:
error: missing closing quote in selection path '}"'

```
