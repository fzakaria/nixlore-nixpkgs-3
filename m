From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] carp: unstable-2018-09-15 -> 0.3.0
Date: Sat, 07 Sep 2019 10:51:10 +0000
Message-ID: <68155.c529096791@nixpkgs.nixlore.dev>
In-Reply-To: <68155@nixpkgs.nixlore.dev>
References: <68155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68155#issuecomment-529096791
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for reference for anyone interested: In order to run the simple example on https://github.com/carp-lang/Carp#a-very-small-example, you need the following environment:

```
nix-shell -p carp SDL2 pkgconfig xlibs.libXinerama xlibs.libXext xlibs.libXcursor xlibs.libXi xlibs.libXrandr xlibs.libXxf86vm xlibs.libXScrnSaver
```

I tested compiling and running the example, everything seemed to work. So this PR looks good to me.
