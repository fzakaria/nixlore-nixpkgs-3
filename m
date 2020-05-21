From: "gguimaraesbr" <gguimaraesbr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Users can't run "nix-collect-garbage -d" any more
Date: Thu, 21 May 2020 22:14:57 +0000
Message-ID: <6244.c632373857@nixpkgs.nixlore.dev>
In-Reply-To: <6244@nixpkgs.nixlore.dev>
References: <6244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6244#issuecomment-632373857
X-GitHub-Login: gguimaraesbr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm facing similar problem after uninstalling vscode.

```
❯ nix-collect-garbage -d
removing old generations of profile /nix/var/nix/profiles/per-user/guilhermefilho/home-manager
removing generation 16
removing old generations of profile /nix/var/nix/profiles/per-user/guilhermefilho/profile
removing old generations of profile /nix/var/nix/profiles/per-user/guilhermefilho/channels
removing old generations of profile /nix/var/nix/profiles/system
removing generation 25
finding garbage collector roots...
removing stale link from '/nix/var/nix/gcroots/auto/007j1mr5szp3cp70chg757k8abnfq4y3' to '/private/var/folders/8x/tmvwknqx1679s05zf5zkdl3m0000gp/T/nix-build-5659-0/result'
removing stale link from '/nix/var/nix/gcroots/auto/lvwb7ia80vl56jf7pfk8kn2j4s8dycw6' to '/private/var/folders/8x/tmvwknqx1679s05zf5zkdl3m0000gp/T/nix-build-5139-0/result'
0 store paths deleted, 0.00 MiB freed
error: cannot unlink '/nix/store/trash/j5yl1h6inih9lm94bsplz8izilvgsyi3-vscode-1.45.0/Applications/Visual Studio Code.app/Contents/CodeResources': Permission denied
```

Any idea?
