From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] GIMP 2.10
Date: Sun, 29 Apr 2018 06:13:31 +0000
Message-ID: <37915.c385228715@nixpkgs.nixlore.dev>
In-Reply-To: <37915@nixpkgs.nixlore.dev>
References: <37915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37915#issuecomment-385228715
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37915&attempt_id=19c9703b-643e-4a89-be60-e1e2a6fa8c7a)

Attempted: gdk_pixbuf, gegl_0_4, mypaint-brushes

The following builds were skipped because they don't evaluate on x86_64-darwin: gimp, gimpPlugins.lqrPlugin, gmic, ufraw

Partial log (click to expand)
```
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


/nix/store/jyx6bskdg34s7g6nfw5d5ffcpwmbc9ay-gdk-pixbuf-2.36.7
/nix/store/zkdh2safrzcad465bl62l5rbqy11yqcq-gegl-0.4.0
/nix/store/c1vshikx6v2lidfds3i95839zjzc7m8p-mypaint-brushes-1.3.0
```
