From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /etc/sane.d/net.conf path collision
Date: Wed, 16 Oct 2019 17:46:32 +0000
Message-ID: <71236.c542815336@nixpkgs.nixlore.dev>
In-Reply-To: <71236@nixpkgs.nixlore.dev>
References: <71236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71236#issuecomment-542815336
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something isn't right there. I have `hardware.sane.enable = true` in my `configuration.nix`, but I have no `/etc/sane.d` whatsoever:

~~~
$ ls /etc/san*
zsh: no matches found: /etc/san*
~~~
