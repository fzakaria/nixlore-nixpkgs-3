From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm: 1.24.0 -> 1.26.0
Date: Sun, 29 Jul 2018 09:57:48 +0000
Message-ID: <43681.c408665248@nixpkgs.nixlore.dev>
In-Reply-To: <43681@nixpkgs.nixlore.dev>
References: <43681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43681#issuecomment-408665248
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43681&attempt_id=7464e2a4-49a7-4ba1-b55e-d990924e48d0)

The following builds were skipped because they don't evaluate on aarch64-linux: tests.lightdm

Partial log (click to expand)
```
Cannot nix-instantiate `tests.lightdm' because:
error: attribute 'lightdm' in selection path 'tests.lightdm' not found

```
