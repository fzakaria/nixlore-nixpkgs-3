From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spice-gtk: fix symlink errors, add withPolkit option
Date: Fri, 23 Mar 2018 14:55:20 +0000
Message-ID: <37184.c375691413@nixpkgs.nixlore.dev>
In-Reply-To: <37184@nixpkgs.nixlore.dev>
References: <37184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37184#issuecomment-375691413
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37184&attempt_id=86c6e109-6c8f-4772-ba5d-e9884cc070d2)

The following builds were skipped because they don't evaluate on aarch64-linux: spice-gtk.x86_64-linux

Partial log (click to expand)
```
Cannot nix-instantiate `spice-gtk.x86_64-linux' because:
[31;1merror:[0m attribute 'x86_64-linux' in selection path 'spice-gtk.x86_64-linux' not found

```
