From: "seemuth" <seemuth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: 10.0.8 -> 10.0.9
Date: Thu, 24 Dec 2026 15:40:01 +0000
Message-ID: <601643.c8038191621@nixpkgs.nixlore.dev>
In-Reply-To: <601643@nixpkgs.nixlore.dev>
References: <601643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601643#issuecomment-8038191621
X-GitHub-Login: seemuth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could this please be backported to release-26.11?
KiCad 10.0.9 fixes a significant performance regression affecting Wayland and XWayland users, where hidden editor windows cause the entire application to intermittently freeze.
I have reproduced this on NixOS 26.11 with KiCad 10.0.8, wxWidgets 3.3.4, and Sway.
Upstream issue: https://gitlab.com/kicad/code/kicad/-/issues/25969
