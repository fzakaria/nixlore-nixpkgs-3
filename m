From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] efl: patch binary to handle manual dependency on libcurl.so
Date: Tue, 27 Mar 2018 17:28:59 +0000
Message-ID: <37920.c376608496@nixpkgs.nixlore.dev>
In-Reply-To: <37920@nixpkgs.nixlore.dev>
References: <37920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37920#issuecomment-376608496
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37920&attempt_id=66d86357-04ab-43bf-a716-bb389996e4bc)

The following builds were skipped because they don't evaluate on x86_64-darwin: efl, econnman, enlightenment, ephoto, rage, terminology

Partial log (click to expand)
```

Cannot nix-instantiate `ephoto' because:
[31;1merror:[0m attribute 'ephoto' in selection path 'ephoto' not found

Cannot nix-instantiate `rage' because:
[31;1merror:[0m attribute 'rage' in selection path 'rage' not found

Cannot nix-instantiate `terminology' because:
[31;1merror:[0m attribute 'terminology' in selection path 'terminology' not found

```
