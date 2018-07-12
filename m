From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-rotate-key: init at 1.0.0
Date: Thu, 12 Jul 2018 07:46:14 +0000
Message-ID: <43384.c404420955@nixpkgs.nixlore.dev>
In-Reply-To: <43384@nixpkgs.nixlore.dev>
References: <43384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43384#issuecomment-404420955
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43384&attempt_id=d52de080-fc5d-44eb-a725-86d59e95cab9)

The following builds were skipped because they don't evaluate on aarch64-linux: aws-rotate-key

Partial log (click to expand)
```
Cannot nix-instantiate `aws-rotate-key' because:
error: attribute 'aws-rotate-key' in selection path 'aws-rotate-key' not found

```
