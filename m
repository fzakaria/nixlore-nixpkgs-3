From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-rotate-key: 1.0.0 -> 1.0.3
Date: Mon, 01 Oct 2018 19:36:43 +0000
Message-ID: <47607.c426035348@nixpkgs.nixlore.dev>
In-Reply-To: <47607@nixpkgs.nixlore.dev>
References: <47607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47607#issuecomment-426035348
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47607&attempt_id=f4d41d24-59a0-4828-bfbd-352baa3837b1)

The following builds were skipped because they don't evaluate on aarch64-linux: aws_rotate_key

Partial log (click to expand)
```
Cannot nix-instantiate `aws_rotate_key' because:
error: attribute 'aws_rotate_key' in selection path 'aws_rotate_key' not found

```
