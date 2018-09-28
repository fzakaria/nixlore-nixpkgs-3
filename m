From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-env: init at 0.4
Date: Fri, 28 Sep 2018 07:20:16 +0000
Message-ID: <47414.c425345685@nixpkgs.nixlore.dev>
In-Reply-To: <47414@nixpkgs.nixlore.dev>
References: <47414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47414#issuecomment-425345685
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47414&attempt_id=aeb58aa6-f7c3-4e25-b1b7-ce0ad468b8bc)

The following builds were skipped because they don't evaluate on x86_64-linux: aws-env

Partial log (click to expand)
```
Cannot nix-instantiate `aws-env' because:
error: attribute 'aws-env' in selection path 'aws-env' not found

```
