From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spice-gtk: fix symlink errors, add withPolkit option
Date: Fri, 23 Mar 2018 14:55:22 +0000
Message-ID: <37184.c375691427@nixpkgs.nixlore.dev>
In-Reply-To: <37184@nixpkgs.nixlore.dev>
References: <37184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37184#issuecomment-375691427
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37184&attempt_id=f882a239-add1-4e6a-aa4a-1063a866ae80)

The following builds were skipped because they don't evaluate on x86_64-linux: spice-gtk.x86_64-linux

Partial log (click to expand)
```
Cannot nix-instantiate `spice-gtk.x86_64-linux' because:
error: attribute 'x86_64-linux' in selection path 'spice-gtk.x86_64-linux' not found

```
