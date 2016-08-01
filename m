From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Plasma closure size
Date: Mon, 01 Aug 2016 08:41:28 +0000
Message-ID: <17402.c236522282@nixpkgs.nixlore.dev>
In-Reply-To: <17402@nixpkgs.nixlore.dev>
References: <17402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17402#issuecomment-236522282
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel I'm getting thousands of file collisions with this PR. All related to icons:

```
collision between `/nix/store/mv2v338sqzzrkfnxnqj6d7b68qsmamf3-kcalc-16.04.3/share/icons/breeze/actions/16/dialog-tile-clones.svg' and `/nix/store/z84piy2h4n2b4sq00719kr0dcykiglrb-gwenview-16.04.3/share/icons/breeze/actions/16/dialog-tile-clones.svg'
collision between `/nix/store/mv2v338sqzzrkfnxnqj6d7b68qsmamf3-kcalc-16.04.3/share/icons/breeze/actions/16/dialog-transform.svg' and `/nix/store/z84piy2h4n2b4sq00719kr0dcykiglrb-gwenview-16.04.3/share/icons/breeze/actions/16/dialog-transform.svg'
collision between `/nix/store/mv2v338sqzzrkfnxnqj6d7b68qsmamf3-kcalc-16.04.3/share/icons/breeze/actions/16/dialog-xml-editor.svg' and `/nix/store/z84piy2h4n2b4sq00719kr0dcykiglrb-gwenview-16.04.3/share/icons/breeze/actions/16/dialog-xml-editor.svg'
collision between `/nix/store/mv2v338sqzzrkfnxnqj6d7b68qsmamf3-kcalc-16.04.3/share/icons/breeze/actions/16/dirsync.svg' and `/nix/store/z84piy2h4n2b4sq00719kr0dcykiglrb-gwenview-16.04.3/share/icons/breeze/actions/16/dirsync.svg'
collision between `/nix/store/mv2v338sqzzrkfnxnqj6d7b68qsmamf3-kcalc-16.04.3/share/icons/breeze/actions/16/distribute-horizontal-baseline.svg' and `/nix/store/z84piy2h4n2b4sq00719kr0dcykiglrb-gwenview-16.04.3/share/icons/breeze/actions/16/distribute-horizontal-baseline.svg'
collision between `/nix/store/mv2v338sqzzrkfnxnqj6d7b68qsmamf3-kcalc-16.04.3/share/icons/breeze/actions/16/distribute-horizontal-center.svg' and `/nix/store/z84piy2h4n2b4sq00719kr0dcykiglrb-gwenview-16.04.3/share/icons/breeze/actions/16/distribute-horizontal-center.svg'
```
