From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Replace several activation script snippets with declarative configuration
Date: Sun, 30 Sep 2018 19:41:21 +0000
Message-ID: <47563.c425745994@nixpkgs.nixlore.dev>
In-Reply-To: <47563@nixpkgs.nixlore.dev>
References: <47563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47563#issuecomment-425745994
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47563&attempt_id=f6a48383-51b1-4bb3-aa07-f995ab5ae73d)

The following builds were skipped because they don't evaluate on x86_64-linux: tests.boot.boot-stage1

Partial log (click to expand)
```
Cannot nix-instantiate `tests.boot.boot-stage1' because:
error: attribute 'boot-stage1' in selection path 'tests.boot.boot-stage1' not found

```
