From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell: `.hdevtools.sock' has an unsupported type
Date: Sun, 27 Dec 2020 04:12:17 +0000
Message-ID: <3148.c751423846@nixpkgs.nixlore.dev>
In-Reply-To: <3148@nixpkgs.nixlore.dev>
References: <3148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3148#issuecomment-751423846
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If someone finds this, 6 years later, with a similar issue as mine:

I did `let HOME = /Users/kubukoz;` and used it in a `shellInit` string of nix-darwin's configuration. 

Got the same errors, using a string instead of a path fixed it.
