From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] gobject-introspection: Fix macos shared lib paths
Date: Mon, 10 Sep 2018 21:45:55 +0000
Message-ID: <46312.c420071997@nixpkgs.nixlore.dev>
In-Reply-To: <46312@nixpkgs.nixlore.dev>
References: <46312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46312#issuecomment-420071997
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46312&attempt_id=f12ba2a5-4a1d-4fa9-bbbf-26743cb582f3)

The following builds were skipped because they don't evaluate on x86_64-linux: gobject-introspection

Partial log (click to expand)
```
Cannot nix-instantiate `gobject-introspection' because:
error: attribute 'gobject-introspection' in selection path 'gobject-introspection' not found

```
