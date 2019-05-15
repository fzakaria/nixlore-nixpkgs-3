From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gegl_0_4: 0.4.14 -> 0.4.16
Date: Wed, 15 May 2019 19:46:19 +0000
Message-ID: <61292.c492797349@nixpkgs.nixlore.dev>
In-Reply-To: <61292@nixpkgs.nixlore.dev>
References: <61292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61292#issuecomment-492797349
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nix-review pr 61292` [1](https://github.com/Mic92/nix-review)

  2 package are marked as broken and were skipped:
- gimpPlugins.focusblur
  - gimpPlugins.texturize

  18 package were build:
- gegl_0_4
  - gimp
  - gimp-with-plugins
  - gimpPlugins.exposureBlend
  - gimpPlugins.fourier
  - gimpPlugins.gap
  - gimpPlugins.gimplensfun
  - gimpPlugins.gmic
  - gimpPlugins.lightning
  - gimpPlugins.lqrPlugin
  - gimpPlugins.resynthesizer
  - gimpPlugins.resynthesizer2
  - gimpPlugins.ufraw
  - gimpPlugins.waveletSharpen
  - gmic
  - gnome3.gegl_0_4
  - gnome3.gnome-photos
  - ufraw

---
The failing two are `meta.broken = true;`
