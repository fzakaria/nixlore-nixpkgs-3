From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwm-status: init at 0.4.0
Date: Sun, 10 Jun 2018 22:33:53 +0000
Message-ID: <41726.c396087368@nixpkgs.nixlore.dev>
In-Reply-To: <41726@nixpkgs.nixlore.dev>
References: <41726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41726#issuecomment-396087368
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the package. It looks nice and I'll probably give it a shot soon :)

Have you considered declaring the runtime dependency "xsetroot" in the package? It probably only works (on NixOS) because the xserver module puts that binary in the system path. If you are running dwm-status on any non-nixos system that is using nix that will probably fail (unless it is in the PATH by accident).
