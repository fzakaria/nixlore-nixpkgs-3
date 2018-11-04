From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 1password: 0.5.3 -> 0.5.4
Date: Sun, 04 Nov 2018 07:32:35 +0000
Message-ID: <49719.c435648607@nixpkgs.nixlore.dev>
In-Reply-To: <49719@nixpkgs.nixlore.dev>
References: <49719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49719#issuecomment-435648607
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49719&attempt_id=7f80c222-bdc9-46c7-bc96-33936ed60f06)

The following builds were skipped because they don't evaluate on x86_64-darwin: 1password

Partial log (click to expand)
```
Cannot nix-instantiate `1password' because:
error: attribute '1password' in selection path '1password' not found

```
