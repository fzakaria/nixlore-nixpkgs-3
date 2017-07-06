From: "rubenmoor" <rubenmoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3blocks: 1.4 (NEW) (WIP)
Date: Thu, 06 Jul 2017 11:25:34 +0000
Message-ID: <11626.c313369522@nixpkgs.nixlore.dev>
In-Reply-To: <11626@nixpkgs.nixlore.dev>
References: <11626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11626#issuecomment-313369522
X-GitHub-Login: rubenmoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK. In my opinion this is specific to the i3blocks nix package. The i3blocks documentation itself is clear: just put the path to the script (e.g. /usr/share/i3blocks/volume).

But in nixos, I don't know what the path to the script is. And I saw that the nixos package for i3blocks somehow wraps those scripts, so someone did some work there.
