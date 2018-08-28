From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-hardkernel: 4.14.55-146 -> 4.14.66-147
Date: Tue, 28 Aug 2018 04:38:46 +0000
Message-ID: <45689.c416448952@nixpkgs.nixlore.dev>
In-Reply-To: <45689@nixpkgs.nixlore.dev>
References: <45689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45689#issuecomment-416448952
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45689&attempt_id=9732ee32-64f5-43e8-952c-e23c88671053)

The following builds were skipped because they don't evaluate on aarch64-linux: linux-hardkernel

Partial log (click to expand)
```
Cannot nix-instantiate `linux-hardkernel' because:
error: attribute 'linux-hardkernel' in selection path 'linux-hardkernel' not found

```
