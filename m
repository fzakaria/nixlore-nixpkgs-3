From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix dockertools.pullImage on darwin
Date: Wed, 11 Jul 2018 19:45:39 +0000
Message-ID: <41908.c404288193@nixpkgs.nixlore.dev>
In-Reply-To: <41908@nixpkgs.nixlore.dev>
References: <41908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41908#issuecomment-404288193
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41908&attempt_id=99003c52-3a8f-415c-a256-6b62f13bdca1)

The following builds were skipped because they don't evaluate on x86_64-darwin: spokeo

Partial log (click to expand)
```
Cannot nix-instantiate `spokeo' because:
[31;1merror:[0m attribute 'spokeo' in selection path 'spokeo' not found

```
