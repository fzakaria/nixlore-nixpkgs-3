From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libraw: 0.19.3 -> 0.19.5
Date: Mon, 07 Oct 2019 15:35:07 +0000
Message-ID: <70635.r298220506@nixpkgs.nixlore.dev>
In-Reply-To: <70635@nixpkgs.nixlore.dev>
References: <70635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70635#pullrequestreview-298220506
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS (1 Package broken on master)
diff LGTM
executables still seem to work

```
[44 built (1 failed), 263 copied (608.9 MiB), 122.8 MiB DL]
error: build of '/nix/store/7065bxz3n7swl1cmr5rz8fpqx0yx1as4-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/70635
1 package failed to build:
photoflow

42 package were build:
deepin.deepin-image-viewer enlightenment.econnman enlightenment.efl enlightenment.enlightenment enlightenment.ephoto enlightenment.rage enlightenment.terminology gegl_0_4 gimp gimp-with-plugins gimpPlugins.exposureBlend gimpPlugins.fourier gimpPlugins.gap gimpPlugins.gimplensfun gimpPlugins.gmic gimpPlugins.lightning gimpPlugins.lqrPlugin gimpPlugins.resynthesizer gimpPlugins.ufraw gimpPlugins.waveletSharpen gmic-qt-krita gnome-photos gnome3.gegl_0_4 gnome3.shotwell gthumb gwenview kdeApplications.kdegraphics-thumbnailers libsForQt5.libkdcraw krita libraw libsForQt511.libkdcraw luminanceHDR megasync nomacs pantheon.elementary-photos photoqt python27Packages.pythonefl python27Packages.rawkit python37Packages.pythonefl python37Packages.rawkit rapid-photo-downloader ufraw

```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
