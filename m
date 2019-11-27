From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Mutter eglstreams
Date: Wed, 27 Nov 2019 11:53:14 +0000
Message-ID: <70295.c559056276@nixpkgs.nixlore.dev>
In-Reply-To: <70295@nixpkgs.nixlore.dev>
References: <70295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70295#issuecomment-559056276
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably hitting this, mesa removed a bunch of headers in 19.2.2: https://github.com/NixOS/nixpkgs/pull/72999

Looks like `mesa_glu` is correct now, and we need this fix too: https://github.com/NVIDIA/egl-wayland/pull/24

Will make PR.
