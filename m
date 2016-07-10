From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 32 bits builds?
Date: Sun, 10 Jul 2016 01:20:55 +0000
Message-ID: <16829.c231565186@nixpkgs.nixlore.dev>
In-Reply-To: <16829@nixpkgs.nixlore.dev>
References: <16829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16829#issuecomment-231565186
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far, as I can tell, Hydra does build packages for i686 (irssi is [not an exception](http://hydra.nixos.org/build/37404334)).

Your issue may be caused by binary caches misconfiguration. Could you please post the content of `/etc/nix/nix.conf` here?
