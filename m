From: "tg-x" <tg-x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Wayland Support
Date: Tue, 18 Oct 2016 20:36:03 +0000
Message-ID: <5071.c254631524@nixpkgs.nixlore.dev>
In-Reply-To: <5071@nixpkgs.nixlore.dev>
References: <5071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5071#issuecomment-254631524
X-GitHub-Login: tg-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now both [GTK](https://github.com/NixOS/nixpkgs/pull/16617) and [Qt](https://github.com/NixOS/nixpkgs/pull/18052) have wayland support enabled.

Added a [config.services.xserver.windowManager.sway](https://github.com/NixOS/nixpkgs/pull/19663) config option that can be used together with wayland-compatible display managers such as SDDM or GDM -- this still requires an X server, though.
