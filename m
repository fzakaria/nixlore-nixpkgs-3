From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] gobject-introspection: Fix macos shared lib paths
Date: Mon, 10 Sep 2018 21:46:14 +0000
Message-ID: <46312.c420072072@nixpkgs.nixlore.dev>
In-Reply-To: <46312@nixpkgs.nixlore.dev>
References: <46312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46312#issuecomment-420072072
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46312&attempt_id=e74b3bb0-c79e-4af6-8506-ecd69d45123b)

The following builds were skipped because they don't evaluate on aarch64-linux: gobject-introspection

Partial log (click to expand)
```
Cannot nix-instantiate `gobject-introspection' because:
error: attribute 'gobject-introspection' in selection path 'gobject-introspection' not found

```
