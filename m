From: "amozeo" <amozeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-settings could not find the registry key file
Date: Tue, 06 May 2025 11:15:29 +0000
Message-ID: <17810.c2854187537@nixpkgs.nixlore.dev>
In-Reply-To: <17810@nixpkgs.nixlore.dev>
References: <17810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17810#issuecomment-2854187537
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not able to reproduce this on nixos-24.11 on commit 5b35d248e9206c1f3baf8de6a7683fee126364aa with nvidia driver on `575.51.02`. I do not have intel and nvidia GPUs as author of this issue has, meaning I only have nvidia GPU.

```
❯ nvidia-settings

ERROR: libEGL setup error : libEGL.so.1: cannot open shared object file: No such file or directory


(nvidia-settings:2840130): GLib-GObject-CRITICAL **: 13:12:42.846: g_object_unref: assertion 'G_IS_OBJECT (object)' failed
```
