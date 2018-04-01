From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add `gcompris` educational package
Date: Sun, 01 Apr 2018 07:10:46 +0000
Message-ID: <37377.c377767746@nixpkgs.nixlore.dev>
In-Reply-To: <37377@nixpkgs.nixlore.dev>
References: <37377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37377#issuecomment-377767746
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37377&attempt_id=a7177cc0-2182-42bd-a445-9143e5c14fea)

The following builds were skipped because they don't evaluate on x86_64-linux: qmlbox2d

Partial log (click to expand)
```
Cannot nix-instantiate `qmlbox2d' because:
[31;1merror:[0m attribute 'qmlbox2d' in selection path 'qmlbox2d' not found

```
