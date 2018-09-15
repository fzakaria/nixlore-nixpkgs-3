From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Elm: widen language-glsl dependency, pick up minor updates
Date: Sat, 15 Sep 2018 20:51:11 +0000
Message-ID: <46710.c421632639@nixpkgs.nixlore.dev>
In-Reply-To: <46710@nixpkgs.nixlore.dev>
References: <46710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46710#issuecomment-421632639
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46710&attempt_id=b3a88fdc-1878-4fae-8572-ab9f8790263f)

The following builds were skipped because they don't evaluate on x86_64-darwin: elm

Partial log (click to expand)
```
Cannot nix-instantiate `elm' because:
error: attribute 'elm' in selection path 'elm' not found

```
