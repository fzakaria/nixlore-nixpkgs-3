From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sphinx-jinja: 0.2.1 -> 1.1.0, Python 3 support
Date: Mon, 03 Sep 2018 18:19:07 +0000
Message-ID: <45763.c418172712@nixpkgs.nixlore.dev>
In-Reply-To: <45763@nixpkgs.nixlore.dev>
References: <45763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45763#issuecomment-418172712
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45763&attempt_id=21b2b0f5-1cf2-4a73-bda2-a24d40eb6d42)

The following builds were skipped because they don't evaluate on x86_64-darwin: sphinx-jinja

Partial log (click to expand)
```
Cannot nix-instantiate `sphinx-jinja' because:
error: attribute 'sphinx-jinja' in selection path 'sphinx-jinja' not found

```
