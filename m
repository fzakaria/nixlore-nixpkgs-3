From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: update systemd service config according to upstream example
Date: Sun, 27 Sep 2015 14:59:49 +0000
Message-ID: <9984.c143564872@nixpkgs.nixlore.dev>
In-Reply-To: <9984@nixpkgs.nixlore.dev>
References: <9984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9984#issuecomment-143564872
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not use the upstream unit directly (via `systemd.packages`)?
