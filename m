From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add screenkey to screencast your keys
Date: Thu, 18 Sep 2014 16:23:50 +0000
Message-ID: <4146.c56064504@nixpkgs.nixlore.dev>
In-Reply-To: <4146@nixpkgs.nixlore.dev>
References: <4146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4146#issuecomment-56064504
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK this is an unmaintained fork of key-mon, but @DamienCassou reported the following error when running key-mon in GNOME3:

```
...
/nix/store/pyiwd39li589iiw79hzh2ciz9yzi1jbc-key-mon-1.17/lib/python2.7/site-packages/keymon/lazy_pixbuf_creator.py:109: GtkWarning: Cannot open pixbuf loader module file '/nix/store/2q1dzanlw8afpljz2jvvjdxlb3xzhv7f-librsvg-2.36.4/lib/gdk-pixbuf/loaders.cache:/nix/store/8ja0kd8w9c7p4a0q6jyz29w8i3n0g5n2-gnome-shell-3.12.2/lib/gdk-pixbuf-loaders-2.0/gnome-shell-3.12.2/loaders.cache': No such file or directory

This likely means that your installation is broken.
...
```

@lethalman do you happen to know how to fix this? (perhaps @DamienCassou can try `env -i key-mon` later to see if some environment variable is interfering).
