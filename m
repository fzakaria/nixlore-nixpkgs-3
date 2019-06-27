From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: fix build Aarch64
Date: Thu, 27 Jun 2019 21:13:38 +0000
Message-ID: <63875.c506513932@nixpkgs.nixlore.dev>
In-Reply-To: <63875@nixpkgs.nixlore.dev>
References: <63875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63875#issuecomment-506513932
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

huh darwin is failing to configure at
```
meson.build:368:4: ERROR: Problem encountered: Cannot build GLX support without X11 platform support and at least one OpenGL API
```
