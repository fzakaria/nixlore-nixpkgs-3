From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libinput: 1.32.0 -> 1.33.0
Date: Thu, 17 Dec 2026 12:17:14 +0000
Message-ID: <602730.c7805651481@nixpkgs.nixlore.dev>
In-Reply-To: <602730@nixpkgs.nixlore.dev>
References: <602730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602730#issuecomment-7805651481
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you backport [this patch](https://gitlab.freedesktop.org/libinput/libinput/-/commit/f3260513579a30495c2234e98864435428dbeab9)? It should help to avoid [panicking when](https://gitlab.freedesktop.org/libinput/libinput/-/work_items/1389) [using touchpad](https://github.com/niri-wm/niri/issues/4923).
