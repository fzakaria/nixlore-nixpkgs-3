From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gremlin-console: init at 3.3.3
Date: Mon, 12 Nov 2018 17:16:48 +0000
Message-ID: <47511.c437960686@nixpkgs.nixlore.dev>
In-Reply-To: <47511@nixpkgs.nixlore.dev>
References: <47511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47511#issuecomment-437960686
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47511&attempt_id=70ec0e47-e780-4605-96f8-11e7e641da15)

The following builds were skipped because they don't evaluate on x86_64-darwin: gremlin

Partial log (click to expand)
```
Cannot nix-instantiate `gremlin' because:
error: attribute 'gremlin' in selection path 'gremlin' not found

```
