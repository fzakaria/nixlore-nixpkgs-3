From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babl: 0.1.50 -> 0.1.52
Date: Thu, 05 Jul 2018 08:19:26 +0000
Message-ID: <43058.c402643256@nixpkgs.nixlore.dev>
In-Reply-To: <43058@nixpkgs.nixlore.dev>
References: <43058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43058#issuecomment-402643256
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43058&attempt_id=f94baf14-75e2-4522-9366-6f0ad6bf95f4)

Attempted: gimp

Partial log (click to expand)
```


Error: GIMP configuration failed.

  - Error: missing dependency glib-networking
      *** Test for glib-networking failed. This is required.

See the file 'INSTALL' for more help.
builder for '/nix/store/j4cl1n3dg8vj5wsnr3sb3kpfh11x8knk-gimp-2.10.2.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/j4cl1n3dg8vj5wsnr3sb3kpfh11x8knk-gimp-2.10.2.drv' failed
```
