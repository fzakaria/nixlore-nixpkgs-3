From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sphinx-jinja: 0.2.1 -> 1.1.0, Python 3 support
Date: Mon, 03 Sep 2018 18:19:08 +0000
Message-ID: <45763.c418172715@nixpkgs.nixlore.dev>
In-Reply-To: <45763@nixpkgs.nixlore.dev>
References: <45763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45763#issuecomment-418172715
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45763&attempt_id=8e16c86b-61a2-4369-95d0-1154d9ea7aa1)

The following builds were skipped because they don't evaluate on x86_64-linux: sphinx-jinja

Partial log (click to expand)
```
Cannot nix-instantiate `sphinx-jinja' because:
error: attribute 'sphinx-jinja' in selection path 'sphinx-jinja' not found

```
