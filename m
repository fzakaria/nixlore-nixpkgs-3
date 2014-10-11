From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Xmobar 0.22
Date: Sat, 11 Oct 2014 16:29:13 +0000
Message-ID: <4473.c58755361@nixpkgs.nixlore.dev>
In-Reply-To: <4473@nixpkgs.nixlore.dev>
References: <4473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4473#issuecomment-58755361
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The simplest way is xmobar = pkgs.xmobar; and keeping the actual definition in all-packages.nix. That would ensure compatibility, at least.
