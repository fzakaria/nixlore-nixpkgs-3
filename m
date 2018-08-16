From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [18.03] openssl 1.0.2p & 1.1.0i
Date: Thu, 16 Aug 2018 17:27:17 +0000
Message-ID: <45082.c413623012@nixpkgs.nixlore.dev>
In-Reply-To: <45082@nixpkgs.nixlore.dev>
References: <45082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45082#issuecomment-413623012
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45082&attempt_id=fd94565f-68bd-4050-b8b4-bc7c5be8a77d)

The following builds were skipped because they don't evaluate on aarch64-linux: tests.tor

Partial log (click to expand)
```
Cannot nix-instantiate `tests.tor' because:
error: attribute 'tor' in selection path 'tests.tor' not found

```
