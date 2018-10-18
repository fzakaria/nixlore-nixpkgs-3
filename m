From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] gstreamer: 1.14.2 -> 1.14.4
Date: Thu, 18 Oct 2018 20:39:13 +0000
Message-ID: <48600.c431154225@nixpkgs.nixlore.dev>
In-Reply-To: <48600@nixpkgs.nixlore.dev>
References: <48600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48600#issuecomment-431154225
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48600&attempt_id=215ea350-68b9-4dac-afd7-c2a48114dded)

Attempted: python2.pkgs.gst-python, python3.pkgs.gst-python

The following builds were skipped because they don't evaluate on x86_64-darwin: gst_all_1

Partial log (click to expand)
```
  File "/nix/store/zcdwfrp3j2wcd4jqr5v3rnial3fhcy4n-python2.7-pygobject-3.26.1/lib/python2.7/site-packages/gi/module.py", line 220, in __getattr__
    wrapper = metaclass(name, bases, dict_)
  File "/nix/store/zcdwfrp3j2wcd4jqr5v3rnial3fhcy4n-python2.7-pygobject-3.26.1/lib/python2.7/site-packages/gi/types.py", line 234, in __init__
    register_interface_info(cls.__info__.get_g_type())
TypeError: must be an interface
-------

Full log written to /private/tmp/nix-build-python2.7-gst-python-1.14.4.drv-0/gst-python-1.14.4/build/meson-logs/testlog.txt
builder for '/nix/store/k8adya3nxgj3n05ky062f342fyciii3w-python2.7-gst-python-1.14.4.drv' failed with exit code 2
error: build of '/nix/store/k8adya3nxgj3n05ky062f342fyciii3w-python2.7-gst-python-1.14.4.drv', '/nix/store/x3xxb8m4wzrsvj8gxrzzccshywnaln7f-python3.6-gst-python-1.14.4.drv' failed
```
