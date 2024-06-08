From: "igorgue" <igorgue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [WebkitGTK/NVIDIA] Epiphany sometimes doesn't display websites
Date: Sat, 08 Jun 2024 04:19:35 +0000
Message-ID: <32580.c2155800775@nixpkgs.nixlore.dev>
In-Reply-To: <32580@nixpkgs.nixlore.dev>
References: <32580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32580#issuecomment-2155800775
X-GitHub-Login: igorgue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just want to mention that I'm using `webkitgtk-6` (with Rust and libadwaita) on `Hyprland` and I had to setup the `WEBKIT_DISABLE_COMPOSITING_MODE=1` variable to display a Webkit WebView inside of the app on startup, a new tab somehow does work.

This looks like a crazy bug...
