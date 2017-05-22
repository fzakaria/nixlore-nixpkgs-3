From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to run Sway: "failed to load driver"
Date: Mon, 22 May 2017 14:28:55 +0000
Message-ID: <25871.c303116596@nixpkgs.nixlore.dev>
In-Reply-To: <25871@nixpkgs.nixlore.dev>
References: <25871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25871#issuecomment-303116596
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you :) setting `hardware.opengl.enable = true;` did the trick.
(internal means it doesn't appear here: http://nixos.org/nixos/options.html ?)
