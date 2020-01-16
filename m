From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: 3.24.12 -> 3.24.13
Date: Thu, 16 Jan 2020 17:01:29 +0000
Message-ID: <77621.c575247740@nixpkgs.nixlore.dev>
In-Reply-To: <77621@nixpkgs.nixlore.dev>
References: <77621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77621#issuecomment-575247740
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gah, forgot to check darwin of course, it fails on staging-next now: https://hydra.nixos.org/build/110591805. The log is gone for some reason, but I'm guessing this is the problem: https://gitlab.gnome.org/GNOME/gtk/issues/2279
