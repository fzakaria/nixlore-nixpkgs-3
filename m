From: "purefn" <purefn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xmonad-with-packages broken by enableSeparateDocOutput
Date: Thu, 17 Aug 2017 00:32:44 +0000
Message-ID: <27982.c322936262@nixpkgs.nixlore.dev>
In-Reply-To: <27982@nixpkgs.nixlore.dev>
References: <27982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27982#issuecomment-322936262
X-GitHub-Login: purefn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a work around for this? I just did a `nix-channel --update && nix-env -u` and my `xmonad-with-packages` install is running into a similar collision the OP mentioned.

```
Use of uninitialized value $stat2 in numeric ne (!=) at /nix/store/yc66k23wjs8lb3b1pr0vlray3p9vh45n-builder.pl line 74.
Use of uninitialized value $stat1 in numeric ne (!=) at /nix/store/yc66k23wjs8lb3b1pr0vlray3p9vh45n-builder.pl line 74.
collision between `/nix/store/h0p1in9zy3byvbvw3xl96p504dlmk5zy-xmonad-with-packages/share/man' and `'
```
