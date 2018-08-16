From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [18.03] openssl 1.0.2p & 1.1.0i
Date: Thu, 16 Aug 2018 17:27:26 +0000
Message-ID: <45082.c413623062@nixpkgs.nixlore.dev>
In-Reply-To: <45082@nixpkgs.nixlore.dev>
References: <45082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45082#issuecomment-413623062
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45082&attempt_id=6743d6e7-67ab-435c-aceb-86d4b4e487fb)

The following builds were skipped because they don't evaluate on x86_64-linux: tests.tor

Partial log (click to expand)
```
Cannot nix-instantiate `tests.tor' because:
error: attribute 'tor' in selection path 'tests.tor' not found

```
