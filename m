From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-hardkernel: 4.14.55-146 -> 4.14.66-147
Date: Tue, 28 Aug 2018 04:38:53 +0000
Message-ID: <45689.c416448973@nixpkgs.nixlore.dev>
In-Reply-To: <45689@nixpkgs.nixlore.dev>
References: <45689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45689#issuecomment-416448973
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45689&attempt_id=1998b46e-1a5d-4069-b2e7-f69c15c93740)

The following builds were skipped because they don't evaluate on x86_64-darwin: linux-hardkernel

Partial log (click to expand)
```
Cannot nix-instantiate `linux-hardkernel' because:
error: attribute 'linux-hardkernel' in selection path 'linux-hardkernel' not found

```
