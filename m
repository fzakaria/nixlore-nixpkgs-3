From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild boot fails when xorg-server build script tries to open directories under /var/tmp
Date: Sun, 30 Oct 2016 14:32:15 +0000
Message-ID: <19673.c257154439@nixpkgs.nixlore.dev>
In-Reply-To: <19673@nixpkgs.nixlore.dev>
References: <19673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19673#issuecomment-257154439
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry `/nix/store/...-xorg-server-1.18.4/share/X11/xkb/compiled` is a symlink. I haven't tried useSandbox but that would probably solve my problem.
