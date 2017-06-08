From: "Danl2620" <Danl2620@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gimp import pygtk error
Date: Thu, 08 Jun 2017 17:52:39 +0000
Message-ID: <223.c307178703@nixpkgs.nixlore.dev>
In-Reply-To: <223@nixpkgs.nixlore.dev>
References: <223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223#issuecomment-307178703
X-GitHub-Login: Danl2620
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just hit this issue installing and running gimp from nix on macOS Sierra. From nix I've installed gimp-2.8.20 and python-2.7.13. Is there another package I need?
```
Traceback (most recent call last):
  File "/nix/store/c8ximh4mvdgkj3dllffy9c46ra71p9dl-gimp-2.8.20/lib/gimp/2.0/plug-ins/.text-brush.py-wrapped", line 21, in <module>
    from gimpfu import *
  File "/Users/danl/.nix-profile/lib/gimp/2.0/python/gimpfu.py", line 76, in <module>
    import gimp
ImportError: could not import pygtk

```
