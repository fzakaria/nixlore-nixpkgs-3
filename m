From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio: 2018-02-09T22-40-05Z -> 2018-03-19T19-22-06Z
Date: Sun, 25 Mar 2018 10:07:19 +0000
Message-ID: <37740.c375958910@nixpkgs.nixlore.dev>
In-Reply-To: <37740@nixpkgs.nixlore.dev>
References: <37740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37740#issuecomment-375958910
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37740&attempt_id=8fb00980-05b3-4c01-8587-0d6817bff2c1)

The following builds were skipped because they don't evaluate on aarch64-linux: tests.minio

Partial log (click to expand)
```
Cannot nix-instantiate `tests.minio' because:
[31;1merror:[0m attribute 'minio' in selection path 'tests.minio' not found

```
