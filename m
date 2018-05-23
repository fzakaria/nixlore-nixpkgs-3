From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gmsh fails to run due to missing shared library
Date: Wed, 23 May 2018 10:24:41 +0000
Message-ID: <40976.c391298540@nixpkgs.nixlore.dev>
In-Reply-To: <40976@nixpkgs.nixlore.dev>
References: <40976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40976#issuecomment-391298540
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird.

```
nix build nixpkgs.gmsh && ldd result/bin/gmsh
...
        libgfortran.so.4 => not found
        libgfortran.so.4 => /nix/store/irh4sy0gay53xk046lwncrrr3dvj71wv-gfortran-7.3.0-lib/lib/libgfortran.so.4 (0x00007f59665f0000)
...
```
