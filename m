From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] GIMP 2.10
Date: Sun, 29 Apr 2018 05:42:47 +0000
Message-ID: <37915.c385227594@nixpkgs.nixlore.dev>
In-Reply-To: <37915@nixpkgs.nixlore.dev>
References: <37915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37915#issuecomment-385227594
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37915&attempt_id=10fc7c97-4d96-40b7-8d7e-774ecae1d189)

Attempted: gdk_pixbuf, gegl_0_4, mypaint-brushes

The following builds were skipped because they don't evaluate on x86_64-darwin: gimp, gimpPlugins.lqrPlugin, gimpPlugins.ufraw, gmic, ufraw

Partial log (click to expand)
```
/nix/store/zkdh2safrzcad465bl62l5rbqy11yqcq-gegl-0.4.0/lib/libgegl-sc-0.4.dylib: fixing dylib
/nix/store/zkdh2safrzcad465bl62l5rbqy11yqcq-gegl-0.4.0/lib/libgegl-npd-0.4.dylib: fixing dylib
/nix/store/zkdh2safrzcad465bl62l5rbqy11yqcq-gegl-0.4.0/lib/libgegl-0.4.0.dylib: fixing dylib
/nix/store/zkdh2safrzcad465bl62l5rbqy11yqcq-gegl-0.4.0/lib/libgegl-sc-0.4.dylib: fixing dylib
/nix/store/zkdh2safrzcad465bl62l5rbqy11yqcq-gegl-0.4.0/lib/libgegl-npd-0.4.dylib: fixing dylib
/nix/store/zkdh2safrzcad465bl62l5rbqy11yqcq-gegl-0.4.0/lib/libgegl-0.4.0.dylib: fixing dylib
/nix/store/zkdh2safrzcad465bl62l5rbqy11yqcq-gegl-0.4.0/lib/libgegl-sc-0.4.dylib: fixing dylib
/nix/store/jyx6bskdg34s7g6nfw5d5ffcpwmbc9ay-gdk-pixbuf-2.36.7
/nix/store/zkdh2safrzcad465bl62l5rbqy11yqcq-gegl-0.4.0
/nix/store/c1vshikx6v2lidfds3i95839zjzc7m8p-mypaint-brushes-1.3.0
```
