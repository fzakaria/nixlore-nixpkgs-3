From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: patch runfiles.bash to include defaultShellPath in PATH
Date: Thu, 16 Aug 2018 20:53:46 +0000
Message-ID: <44079.c413681336@nixpkgs.nixlore.dev>
In-Reply-To: <44079@nixpkgs.nixlore.dev>
References: <44079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44079#issuecomment-413681336
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44079&attempt_id=77d2c898-ee84-4832-b76c-e18ff8a864d7)

The following builds were skipped because they don't evaluate on aarch64-linux: v

Partial log (click to expand)
```
Cannot nix-instantiate `v' because:
error: attribute 'v' in selection path 'v' not found

```
