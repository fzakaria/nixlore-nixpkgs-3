From: "a1russell" <a1russell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] package Citrix Receiver 13.1
Date: Wed, 04 Nov 2015 03:48:47 +0000
Message-ID: <8458.c153562817@nixpkgs.nixlore.dev>
In-Reply-To: <8458@nixpkgs.nixlore.dev>
References: <8458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8458#issuecomment-153562817
X-GitHub-Login: a1russell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@obadz Well, I do get an error, but I don't think it's the one documented in the comments on the PR. I'm going to keep experimenting with it. Just want to let you know I haven't forgotten.

```
(wfica:23795): GLib-CRITICAL **: Source ID 31 was not found when attempting to remove it
Can not load /nix/store/hybbcq2bs3v90y8pmjj69rj37jvzypcc-citrix-receiver-13.2/opt/citrix-icaclient/lib/ctxh264_fb.so:(null)
Can not load /nix/store/hybbcq2bs3v90y8pmjj69rj37jvzypcc-citrix-receiver-13.2/opt/citrix-icaclient//AUDALSA.DLL:(null)
Segmentation fault
```
