From: "dimatomp" <dimatomp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] broadcom-sta: fix linux-4.8 patch sha
Date: Wed, 19 Apr 2017 22:54:29 +0000
Message-ID: <24969.c295481076@nixpkgs.nixlore.dev>
In-Reply-To: <24969@nixpkgs.nixlore.dev>
References: <24969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24969#issuecomment-295481076
X-GitHub-Login: dimatomp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
    (fetchpatch {
      name = "linux-4.8.patch";
      url = "https://git.archlinux.org/svntogit/community.git/plain/trunk/004-linux48.patch?h=packages/broadcom-wl-dkms&id=8c6d80fc77eb20cbb4fd0eca71fa8a03b9447c3f";
      sha256 = "1g1gazxx67kxyw242cli6bf62il7ikzmf0w6v14k44j6b4bihcax";
    })
```
This worked for me on nixos-17.03; I still don't know how value of sha256 sum could depend on a branch. Maybe I will investigate it a bit later
