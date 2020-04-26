From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luajit_2_0, luajit_2_1: bump to 2020-03-20, GC64 mode switch
Date: Sun, 26 Apr 2020 06:42:53 +0000
Message-ID: <85483.rc415233046@nixpkgs.nixlore.dev>
In-Reply-To: <85483.patch.b67cbe5a2d5b@nixpkgs.nixlore.dev>
References: <85483@nixpkgs.nixlore.dev> <85483.patch.b67cbe5a2d5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85483#discussion_r415233046
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/luajit/2.0.nix b/pkgs/development/interpreters/luajit/2.0.nix
> @@ -1,9 +1,10 @@
> [...]
>  callPackage ./default.nix {
>    inherit self;
> -  version = "2.0.5";
> +  version = "2.0.5-2020-03-20";
> +  rev = "e613105";
>    isStable = true;
> -  sha256 = "0yg9q4q6v028bgh85317ykc9whgxgysp76qzaqgq55y6jy11yjw7";
> +  sha256 = "0z1kl7j1jy9mc281z3bq42rnjpn7spay5jha2455bw6wizy63hmk";

```
hash mismatch in fixed-output derivation '/nix/store/5vc2ad76yva5cksc9l7fsa370ssdxkv2-source':
  wanted: sha256:0z1kl7j1jy9mc281z3bq42rnjpn7spay5jha2455bw6wizy63hmk
  got:    sha256:0k843z90s4hi0qhri6ixy8sv21nig8jwbznpqgqg845ji530kqj7
```
(no idea why)
