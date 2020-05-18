From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sway: How to package the scripts in contrib/
Date: Mon, 18 May 2020 18:05:39 +0000
Message-ID: <87979.c630347664@nixpkgs.nixlore.dev>
In-Reply-To: <87979@nixpkgs.nixlore.dev>
References: <87979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87979#issuecomment-630347664
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> otherwise we risk creating a recommended set of sway related utilities, and get questions like, "why isn't swaylock-effects included in this"

Right

> how about this? https://github.com/NixOS/nixpkgs/compare/master...evils:sway-contrib

The `sway-contrib` part LGTM (but I e.g. don't see the need for the alias).
