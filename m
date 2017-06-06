From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wayland compiler error
Date: Tue, 06 Jun 2017 10:43:03 +0000
Message-ID: <26385.c306448887@nixpkgs.nixlore.dev>
In-Reply-To: <26385@nixpkgs.nixlore.dev>
References: <26385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26385#issuecomment-306448887
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me in `nix-shell -p wayland gcc`, compiling with `gcc main.c -lwayland-client`. It doesn't seem to use any symbols from `-lwayland-server`, and `-lwayland-egl` isn't found. Are you using nix at all for this?
