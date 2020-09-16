From: "Kazimazi" <Kazimazi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chromium: replace update.nix with Python impl
Date: Wed, 16 Sep 2020 00:02:00 +0000
Message-ID: <72932.c693092085@nixpkgs.nixlore.dev>
In-Reply-To: <72932@nixpkgs.nixlore.dev>
References: <72932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72932#issuecomment-693092085
X-GitHub-Login: Kazimazi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What does chromiumDev 87 need to start in native wayland? It always uses xwayland.
**Edit**: might be this issue [Linux builds no longer respects --ozone-platform=wayland](https://bugs.chromium.org/p/chromium/issues/detail?id=1127623&q=xwayland&can=2)
