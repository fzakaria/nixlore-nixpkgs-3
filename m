From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] redshift: drop and rename service to gammastep
Date: Sun, 04 Oct 2026 06:20:28 +0000
Message-ID: <569651.rc4176403593@nixpkgs.nixlore.dev>
In-Reply-To: <569651.patch.9b8d59155ccd@nixpkgs.nixlore.dev>
References: <569651@nixpkgs.nixlore.dev> <569651.patch.9b8d59155ccd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569651#discussion_r4176403593
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261004062028.ZThL4Ei8XsbeeWYTKBSmr6osO7Na2z1yJZmZ5-Kc12w@z>

> diff --git a/nixos/modules/services/desktops/gammastep.nix b/nixos/modules/services/desktops/gammastep.nix

yknow, let's also move this to `services/desktops` instead, because Gammastep works on Wayland as well, and there are a couple X-agnostic services in that tree (like Dunst)
