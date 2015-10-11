From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clementine segfaults
Date: Sun, 11 Oct 2015 19:35:15 +0000
Message-ID: <10326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10326
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Steps to reproduce:
1. On NixOS 15.09, install clementine: `nix-env -iA nixos.clementine`
2. Run clementine and try to play a song.

The result is this:

```
$ clementine
...
(clementine:14064): GStreamer-CRITICAL **: gst_object_unref: assertion 'object != NULL' failed
Segmentation fault
```

(I don't have any gstreamer packages in my profile.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10326
