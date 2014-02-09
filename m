From: "jameshfisher" <jameshfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing gnome-terminal fails; could not find gtk-builder-convert
Date: Sun, 09 Feb 2014 13:57:57 +0000
Message-ID: <1718.c34574439@nixpkgs.nixlore.dev>
In-Reply-To: <1718@nixpkgs.nixlore.dev>
References: <1718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1718#issuecomment-34574439
X-GitHub-Login: jameshfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And `gtk-builder-convert` is on my PATH as root:

```
# which gtk-builder-convert
/run/current-system/sw/bin/gtk-builder-convert

# ll `which gtk-builder-convert`
lrwxrwxrwx 1 root nixbld 80 Jan  1  1970 /run/current-system/sw/bin/gtk-builder-convert -> /nix/store/lv3kh1ywrdnqy6594s1il37qm2dhnc34-gtk+-2.24.22/bin/gtk-builder-convert
```
