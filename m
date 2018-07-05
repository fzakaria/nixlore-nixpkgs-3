From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gimp: 2.10.2 -> 2.10.4
Date: Thu, 05 Jul 2018 11:53:55 +0000
Message-ID: <43066.c402697840@nixpkgs.nixlore.dev>
In-Reply-To: <43066@nixpkgs.nixlore.dev>
References: <43066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43066#issuecomment-402697840
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43066&attempt_id=06496b1a-34ae-41c2-9349-6007a7e8d459)

Attempted: gegl_0_4, gimp

Partial log (click to expand)
```


Error: GIMP configuration failed.

  - Error: missing dependency glib-networking
      *** Test for glib-networking failed. This is required.

See the file 'INSTALL' for more help.
builder for '/nix/store/l2w5p7kyzyychpjznpf59sar6lnhc25x-gimp-2.10.4.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/l2w5p7kyzyychpjznpf59sar6lnhc25x-gimp-2.10.4.drv' failed
```
