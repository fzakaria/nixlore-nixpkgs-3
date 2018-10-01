From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-rotate-key: 1.0.0 -> 1.0.3
Date: Mon, 01 Oct 2018 19:36:41 +0000
Message-ID: <47607.c426035338@nixpkgs.nixlore.dev>
In-Reply-To: <47607@nixpkgs.nixlore.dev>
References: <47607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47607#issuecomment-426035338
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47607&attempt_id=cc739292-8d7e-482d-a3a3-2c5d7d3d1229)

The following builds were skipped because they don't evaluate on x86_64-darwin: aws_rotate_key

Partial log (click to expand)
```
Cannot nix-instantiate `aws_rotate_key' because:
error: attribute 'aws_rotate_key' in selection path 'aws_rotate_key' not found

```
