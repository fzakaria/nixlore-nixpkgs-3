From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.geary: add patch for longer client test timeout
Date: Thu, 07 Nov 2019 21:46:55 +0000
Message-ID: <72998.c551280430@nixpkgs.nixlore.dev>
In-Reply-To: <72998@nixpkgs.nixlore.dev>
References: <72998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72998#issuecomment-551280430
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Michael Gratton is the upstream developer. Is not there an in-tree patch we could use?

Don't think so
* https://gitlab.gnome.org/GNOME/geary/blob/mainline/test/meson.build#L181

Perhaps the goal was to have
* https://gitlab.gnome.org/GNOME/geary/merge_requests/338/diffs

which gives all the tests more time to run.
