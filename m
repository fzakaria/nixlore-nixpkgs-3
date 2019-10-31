From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iosevka: 2.3.0 -> 2.3.2
Date: Thu, 31 Oct 2019 17:18:09 +0000
Message-ID: <72049.r310049930@nixpkgs.nixlore.dev>
In-Reply-To: <72049@nixpkgs.nixlore.dev>
References: <72049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72049#pullrequestreview-310049930
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nix-review pr 72049` [1](https://github.com/Mic92/nix-review)

  5 package are marked as broken and were skipped:
- casperjs
  - facette
  - meguca
  - sage
  - sageWithDoc

  1 package failed to build:
- image_optim

  26 package were build:
- antora
  - create-cycle-app
  - emojione
  - fast-cli
  - gtop
  - hueadm
  - iosevka
  - joplin
  - lessc
  - lumo
  - parity-ui
  - python37Packages.jupyterhub
  - python37Packages.jupyterhub-ldapauthenticator
  - python37Packages.oauthenticator
  - python38Packages.jupyterhub
  - python38Packages.jupyterhub-ldapauthenticator
  - python38Packages.oauthenticator
  - rambox-pro
  - shout
  - slack
  - slack-dark
  - sloc
  - styx
  - thelounge
  - twemoji-color-font
  - wasm-text-gen

---
The `image_optim` failure is unrelated to this, just a proxy blocking access to `pngout` source archive during my review.

Reviewed-by: c0bw3b <c0bw3b@users.noreply.github.com>
