From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-hardkernel: 4.14.55-146 -> 4.14.66-147
Date: Tue, 28 Aug 2018 04:39:44 +0000
Message-ID: <45689.c416449081@nixpkgs.nixlore.dev>
In-Reply-To: <45689@nixpkgs.nixlore.dev>
References: <45689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45689#issuecomment-416449081
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45689&attempt_id=032459eb-9517-4cb6-8203-91adea31ef14)

The following builds were skipped because they don't evaluate on x86_64-linux: linux-hardkernel

Partial log (click to expand)
```
Cannot nix-instantiate `linux-hardkernel' because:
error: attribute 'linux-hardkernel' in selection path 'linux-hardkernel' not found

```
