From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: patch runfiles.bash to include defaultShellPath in PATH
Date: Thu, 16 Aug 2018 20:53:18 +0000
Message-ID: <44079.c413681215@nixpkgs.nixlore.dev>
In-Reply-To: <44079@nixpkgs.nixlore.dev>
References: <44079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44079#issuecomment-413681215
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44079&attempt_id=68071a03-a36c-4ffa-a314-33220f8c39a6)

The following builds were skipped because they don't evaluate on x86_64-darwin: v

Partial log (click to expand)
```
Cannot nix-instantiate `v' because:
error: attribute 'v' in selection path 'v' not found

```
